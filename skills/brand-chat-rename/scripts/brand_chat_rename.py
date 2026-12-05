#!/usr/bin/env python3
"""Rename Brand Concierge -> Brand Chat in replica repos (and Claude skills).

The widget moved from bwb1066/brand-concierge to bwb1066/brand-chat on 2026-12-04:
  old  https://bwb1066.github.io/brand-concierge/widget/brand-concierge.js  (now a stub)
  new  https://bwb1066.github.io/brand-chat/widget/brand-chat.js
  event  brand-concierge:message -> brand-chat:message (the widget emits both)

Nothing breaks if a repo is never patched: the old URL re-exports the new widget.
This script only modernises references.

Dry run by default. Typical use:
  brand_chat_rename.py --scan ~/Documents/work --remote bwb1066          # report
  brand_chat_rename.py --scan ~/Documents/work --remote bwb1066 --apply  # edit + commit
  brand_chat_rename.py ... --apply --push                                # and push
  brand_chat_rename.py --skills [--apply]                                # ~/.claude/skills
"""
import argparse
import json
import os
import re
import shutil
import subprocess
import sys
import tempfile
import time

OWNER = "bwb1066"
OLD_REPO, NEW_REPO = "brand-concierge", "brand-chat"
ALREADY_DONE = {"brand-chat", "brand-chat-config-ui"}
DEFAULT_SCAN = ["~/Documents/work", "~/work", "~/code", "~/projects", "~/dev", "~/src", "~/GitHub"]
FIND = re.compile(r"brand[- _]?concierge|BrandConcierge", re.I)

# Visible labels: a neutral label reads better than "Brand Chat" to a site visitor.
SPECIAL = [
    ("'Ask the Brand Concierge'", "'Ask AI'"),
    ("['concierge', 'Brand Concierge', ICON_SPARKLE]", "['concierge', 'Ask AI', ICON_SPARKLE]"),
]
URLS = [
    ("bwb1066.github.io/brand-concierge/widget/", "bwb1066.github.io/brand-chat/widget/"),
    ("bwb1066/brand-concierge", "bwb1066/brand-chat"),
]
# Widget file names. Skipped in a repo that vendors its own brand-concierge.js/.css
# (an older widget core), where these strings refer to local files.
WIDGET_FILES = [
    ("brand-concierge.js", "brand-chat.js"),
    ("brand-concierge.css", "brand-chat.css"),
    ('src*="brand-concierge"', 'src*="brand-chat"'),
]
CODE = [
    ("brand-concierge:message", "brand-chat:message"),
    ("brand-concierge-trigger", "brand-chat-trigger"),
    ("openBrandConcierge", "openBrandChat"),
]
PROSE = [
    ("Brand Concierge chat widget", "Brand Chat widget"),
    ("Brand Concierge widget", "Brand Chat widget"),
    ("Brand Concierge chat", "Brand Chat"),
    ("Brand Concierge", "Brand Chat"),
    ("brand concierge", "brand chat"),
]
# Left alone on purpose and reported for review: other "brand-concierge" strings
# (AEM block names, CSS classes, vendored cores), conciergeSiteKey, ConciergeBubble.

SKIP_FILES = re.compile(r"(^|/)(node_modules|\.git)/|(package-lock\.json|yarn\.lock|pnpm-lock\.yaml)$")
COMMIT_MSG = """Rename Brand Concierge to Brand Chat

Load the widget from bwb1066.github.io/brand-chat (brand-chat.js) and listen
for brand-chat:message. The old URL is a stub, so nothing breaks before this
is deployed.
"""


def sh(args, cwd=None, check=True):
    r = subprocess.run(args, cwd=cwd, capture_output=True, text=True)
    if check and r.returncode:
        raise RuntimeError(f"{' '.join(args)}: {r.stderr.strip() or r.stdout.strip()}")
    return r.stdout.strip()


def git(repo, *args, check=True):
    return sh(["git", *args], cwd=repo, check=check)


def origin_name(repo):
    url = git(repo, "remote", "get-url", "origin", check=False)
    m = re.search(r"[/:]([^/:]+)/([^/]+?)(\.git)?$", url)
    return (m.group(1), m.group(2)) if m else (None, None)


def find_repos(dirs):
    found = []
    for d in dirs:
        d = os.path.expanduser(d)
        if not os.path.isdir(d):
            continue
        for name in sorted(os.listdir(d)):
            p = os.path.join(d, name)
            if os.path.isdir(os.path.join(p, ".git")):
                found.append(p)
            elif os.path.isdir(p) and not name.startswith("."):
                for sub in sorted(os.listdir(p)):
                    q = os.path.join(p, sub)
                    if os.path.isdir(os.path.join(q, ".git")):
                        found.append(q)
    return found


def clone_remote(owner, local_names, workdir):
    """Clone the owner's repos that aren't on this machine (shallow) into workdir."""
    data = json.loads(sh(["gh", "repo", "list", owner, "--limit", "1000", "--json", "name,isArchived,url"]))
    os.makedirs(workdir, exist_ok=True)
    cloned = []
    for r in data:
        if r["isArchived"] or r["name"] in local_names or r["name"] in ALREADY_DONE or r["name"] == OLD_REPO:
            continue
        dest = os.path.join(workdir, r["name"])
        if not os.path.isdir(dest):
            print(f"  cloning {owner}/{r['name']} (shallow)")
            r2 = subprocess.run(["git", "clone", "-q", "--depth", "1", r["url"], dest], capture_output=True, text=True)
            if r2.returncode:
                print(f"    ! clone failed: {r2.stderr.strip()[:200]}")
                continue
        cloned.append(dest)
    return cloned


def tracked_text_files(repo):
    out = []
    for f in git(repo, "ls-files", "-z").split("\0"):
        if not f or SKIP_FILES.search(f):
            continue
        p = os.path.join(repo, f)
        if not os.path.isfile(p) or os.path.islink(p):
            continue
        try:
            with open(p, encoding="utf-8") as fh:
                text = fh.read()
        except (UnicodeDecodeError, OSError):
            continue
        out.append((f, text))
    return out


def rules_for(files):
    names = {os.path.basename(f) for f, _ in files}
    vendored = bool(names & {"brand-concierge.js", "brand-concierge.css"})
    rules = SPECIAL + URLS + ([] if vendored else WIDGET_FILES) + CODE + PROSE
    return rules, vendored


def js_ok(path):
    if not shutil.which("node"):
        return True
    with tempfile.TemporaryDirectory() as t:
        for ext in (".mjs", ".cjs"):
            c = os.path.join(t, "check" + ext)
            shutil.copy(path, c)
            if subprocess.run(["node", "--check", c], capture_output=True).returncode == 0:
                return True
    return False


def fix_old_widget_clone(repo, apply):
    """A clone of the old widget repo must follow brand-chat, never pull the stub."""
    print(f"\n== {repo}: clone of the OLD widget repo ({OWNER}/{OLD_REPO})")
    print("   Pulling it now would fetch the stub commit that deletes the widget.")
    if not apply:
        print(f"   would: rename origin -> legacy, add origin {OWNER}/{NEW_REPO}, fast-forward main")
        return "old-clone"
    remotes = git(repo, "remote").split()
    if "legacy" not in remotes:
        git(repo, "remote", "rename", "origin", "legacy")
    else:
        git(repo, "remote", "remove", "origin", check=False)
    git(repo, "remote", "add", "origin", f"https://github.com/{OWNER}/{NEW_REPO}.git")
    git(repo, "fetch", "-q", "origin")
    branch = git(repo, "branch", "--show-current")
    git(repo, "branch", "-q", f"--set-upstream-to=origin/main", branch, check=False)
    r = subprocess.run(["git", "merge", "-q", "--ff-only", "origin/main"], cwd=repo, capture_output=True, text=True)
    print("   origin now", NEW_REPO, "-", "fast-forwarded" if r.returncode == 0 else f"NOT fast-forwarded ({r.stderr.strip()[:160]}); merge by hand")
    return "old-clone-fixed"


def process(repo, apply, push):
    owner, name = origin_name(repo)
    if owner == OWNER and name == OLD_REPO and not os.path.exists(os.path.join(repo, "widget", "brand-chat.js")):
        return fix_old_widget_clone(repo, apply)
    if name in ALREADY_DONE or (owner == OWNER and name == OLD_REPO):
        if apply and git(repo, "status", "--porcelain", "-uno") == "":
            git(repo, "pull", "-q", "--ff-only", check=False)
        return "already-done"

    files = tracked_text_files(repo)
    hits = [(f, t) for f, t in files if FIND.search(t)]
    if not hits:
        return "clean"

    rules, vendored = rules_for(files)
    branch = git(repo, "branch", "--show-current") or "(detached)"
    print(f"\n== {repo} [{branch}]" + ("  (vendors its own widget core: file-name rules skipped)" if vendored else ""))

    dirty = set(git(repo, "diff", "--name-only").split()) | set(git(repo, "diff", "--cached", "--name-only").split())
    if apply:
        if git(repo, "rev-parse", "--abbrev-ref", "@{u}", check=False):
            r = subprocess.run(["git", "pull", "-q", "--ff-only"], cwd=repo, capture_output=True, text=True)
            if r.returncode:
                print(f"   ! pull failed, skipping: {r.stderr.strip()[:200]}")
                return "skipped"
        files = tracked_text_files(repo)
        hits = [(f, t) for f, t in files if FIND.search(t)]

    changed, leftovers = [], []
    for f, text in hits:
        new = text
        for a, b in rules:
            new = new.replace(a, b)
        if new != text:
            if f in dirty:
                print(f"   ! {f} has uncommitted changes; skipping this repo")
                return "skipped"
            changed.append((f, text, new))
        for i, line in enumerate(new.splitlines(), 1):
            if FIND.search(line):
                leftovers.append(f"{f}:{i}: {line.strip()[:120]}")

    for f, old, new in changed:
        n = sum(old.count(a) for a, _ in rules)
        print(f"   {'edit' if apply else 'would edit'} {f} ({n} replacement{'s' if n != 1 else ''})")
    trigger = [f for f, _ in files if os.path.basename(f) == "brand-concierge-trigger.js"]
    for f in trigger:
        print(f"   {'rename' if apply else 'would rename'} {f} -> brand-chat-trigger.js")
    if leftovers:
        print("   review (left as is):")
        for l in leftovers[:15]:
            print("     " + l)
        if len(leftovers) > 15:
            print(f"     ... {len(leftovers) - 15} more")
    if not changed and not trigger:
        return "review-only" if leftovers else "clean"
    if not apply:
        return "would-change"

    paths = []
    for f, _, new in changed:
        with open(os.path.join(repo, f), "w", encoding="utf-8") as fh:
            fh.write(new)
        paths.append(f)
    for f in trigger:
        # git mv keeps the edits just written; commit both the old (deleted) and new path.
        nf = os.path.join(os.path.dirname(f), "brand-chat-trigger.js")
        git(repo, "mv", f, nf)
        paths = [p for p in paths if p != f] + [f, nf]
    bad = [p for p in paths if p.endswith(".js") and os.path.exists(os.path.join(repo, p)) and not js_ok(os.path.join(repo, p))]
    if bad:
        print(f"   ! syntax check failed: {bad}; changes left uncommitted for review")
        return "failed"
    git(repo, "add", "-A", "--", *[p for p in paths if os.path.exists(os.path.join(repo, p))])
    r = subprocess.run(["git", "commit", "-q", "--only", "-F", "-", "--", *paths], cwd=repo, input=COMMIT_MSG, text=True, capture_output=True)
    if r.returncode:
        print(f"   ! commit failed: {(r.stderr or r.stdout).strip()[:200]}")
        return "failed"
    print(f"   committed {git(repo, 'log', '--oneline', '-1')[:60]}")
    if push:
        r = subprocess.run(["git", "push", "-q", "origin", branch], cwd=repo, capture_output=True, text=True)
        print("   pushed" if r.returncode == 0 else f"   ! push failed: {r.stderr.strip()[:200]}")
        return "pushed" if r.returncode == 0 else "push-failed"
    return "committed"


def do_skills(apply):
    base = os.path.expanduser("~/.claude/skills")
    if not os.path.isdir(base):
        print("no ~/.claude/skills")
        return
    print(f"\n== Claude skills in {base}")
    targets = []
    for root, dirs, fs in os.walk(base, followlinks=False):
        rel = os.path.relpath(root, base)
        if rel.split(os.sep)[0] in ("synced", "brand-chat-rename") or "node_modules" in root or os.path.islink(root):
            dirs[:] = []
            continue
        dirs[:] = [d for d in dirs if not os.path.islink(os.path.join(root, d))]
        for f in fs:
            p = os.path.join(root, f)
            try:
                t = open(p, encoding="utf-8").read()
            except (UnicodeDecodeError, OSError):
                continue
            new = t
            for a, b in SPECIAL + URLS + WIDGET_FILES + CODE + [("apply-brand-concierge", "apply-brand-chat")] + PROSE:
                new = new.replace(a, b)
            if new != t:
                targets.append((p, new))
    old_dir, new_dir = os.path.join(base, "apply-brand-concierge"), os.path.join(base, "apply-brand-chat")
    for p, _ in targets:
        print(f"   {'edit' if apply else 'would edit'} {os.path.relpath(p, base)}")
    rename_dir = os.path.isdir(old_dir) and not os.path.islink(old_dir) and not os.path.exists(new_dir)
    if rename_dir:
        print(f"   {'rename' if apply else 'would rename'} apply-brand-concierge -> apply-brand-chat (and its trigger asset)")
    print("   (synced/ skills come from claude.ai and are not touched; symlinked skills belong to their repos)")
    if not apply or not (targets or rename_dir):
        return
    backup = os.path.expanduser(f"~/brand-chat-rename/skills-backup-{time.strftime('%Y%m%d-%H%M%S')}")
    os.makedirs(backup, exist_ok=True)
    for p, new in targets:
        dst = os.path.join(backup, os.path.relpath(p, base))
        os.makedirs(os.path.dirname(dst), exist_ok=True)
        shutil.copy2(p, dst)
        with open(p, "w", encoding="utf-8") as fh:
            fh.write(new)
    if rename_dir:
        asset = os.path.join(old_dir, "assets", "brand-concierge-trigger.js")
        if os.path.exists(asset):
            os.rename(asset, os.path.join(old_dir, "assets", "brand-chat-trigger.js"))
        os.rename(old_dir, new_dir)
    print(f"   backup of edited files: {backup}")


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("repos", nargs="*", help="repo paths (in addition to --scan)")
    ap.add_argument("--scan", action="append", help="folder(s) of repos to scan (default: common work folders)")
    ap.add_argument("--remote", metavar="OWNER", help="also clone OWNER's GitHub repos that aren't local (shallow)")
    ap.add_argument("--workdir", default="~/brand-chat-rename/remote", help="where --remote clones go")
    ap.add_argument("--apply", action="store_true", help="edit files and commit (default: dry run)")
    ap.add_argument("--push", action="store_true", help="push the commits (needs --apply)")
    ap.add_argument("--skills", action="store_true", help="also update ~/.claude/skills")
    a = ap.parse_args()
    if a.push and not a.apply:
        ap.error("--push needs --apply")

    repos = [os.path.abspath(os.path.expanduser(r)) for r in a.repos]
    if a.scan or not repos:
        repos += find_repos(a.scan or DEFAULT_SCAN)
    repos = list(dict.fromkeys(repos))
    if a.remote:
        local = {origin_name(r)[1] for r in repos}
        print(f"Looking for {a.remote} repos not on this machine...")
        repos += clone_remote(a.remote, local, os.path.expanduser(a.workdir))

    print(f"{'APPLY' if a.apply else 'DRY RUN'}: {len(repos)} repos{' + push' if a.push else ''}")
    results = {}
    for r in repos:
        try:
            results[r] = process(r, a.apply, a.push)
        except Exception as e:  # keep going; report at the end
            print(f"\n== {r}\n   ! {e}")
            results[r] = "error"
    if a.skills:
        do_skills(a.apply)

    print("\nSummary")
    order = ["would-change", "committed", "pushed", "old-clone", "old-clone-fixed", "review-only", "skipped", "failed", "push-failed", "error", "already-done"]
    for k in order:
        names = [os.path.basename(r) for r, v in results.items() if v == k]
        if names:
            print(f"  {k:16} {len(names):3}  " + ", ".join(names))
    print(f"  {'clean':16} {sum(v == 'clean' for v in results.values()):3}")


if __name__ == "__main__":
    sys.exit(main())
