---
name: brand-chat-rename
description: Patch repos on this machine (and the owner's GitHub repos that aren't cloned here) for the Brand Concierge → Brand Chat rename. Points widget embeds at bwb1066.github.io/brand-chat (brand-chat.js/.css), switches listeners to the brand-chat:message event, renames brand-concierge-trigger.js, fixes clones of the old bwb1066/brand-concierge repo so they follow bwb1066/brand-chat, and updates ~/.claude/skills (apply-brand-concierge → apply-brand-chat). Use when the user asks to apply, finish or roll out the Brand Chat rename on another machine or on repos that weren't updated.
---

# Brand Chat rename

On 2026-12-04 the shared chat widget was renamed from Brand Concierge to Brand Chat:

| | Before | After |
|---|---|---|
| Repo | `bwb1066/brand-concierge` | `bwb1066/brand-chat` (full history) |
| Widget | `https://bwb1066.github.io/brand-concierge/widget/brand-concierge.js` | `https://bwb1066.github.io/brand-chat/widget/brand-chat.js` |
| CSS | `…/brand-concierge.css` | `…/brand-chat.css` |
| Event | `brand-concierge:message` | `brand-chat:message` |
| Skill | `apply-brand-concierge` | `apply-brand-chat` |

**Nothing is broken by an unpatched repo.**
- `bwb1066/brand-concierge` is now a stub. Its `brand-concierge.js` re-exports the new widget, and its CSS files import the new stylesheet.
- The widget emits both event names.
- Installed Tampermonkey scripts keep working through the stub.

This skill only modernizes references. Keep the stub repo alive.

## Run it

The script is `scripts/brand_chat_rename.py` (Python 3, git, and `gh` for `--remote`). It does a dry run by default.

1. **Dry run.** Scan the work folders and clone, shallowly, any `bwb1066` repo that isn't on this machine:
   ```sh
   python3 ~/.claude/skills/brand-chat-rename/scripts/brand_chat_rename.py --scan ~/Documents/work --remote bwb1066 --skills
   ```
   - Without `--scan`, it looks in `~/Documents/work`, `~/work`, `~/code`, `~/projects`, `~/dev`, `~/src` and `~/GitHub`, checking each folder and one level below it.
   - You can also pass repo paths directly.
   - `--remote` clones go to `~/brand-chat-rename/remote/`.
2. **Show the user the report**:
   - each repo that would change, with its files;
   - "review (left as is)" lines;
   - any clone of the old widget repo it found.
   Ask before going on.
3. **Apply.** This pulls each repo (fast-forward only), edits the files, renames the trigger file, syntax-checks the JS and commits locally with the message "Rename Brand Concierge to Brand Chat":
   ```sh
   python3 …/brand_chat_rename.py --scan ~/Documents/work --remote bwb1066 --skills --apply
   ```
4. **Push only when the user says so.** Pushing redeploys each site; AEM sites go live from `main` within seconds. Re-run with `--apply --push`; repos already done are skipped.
5. For Next.js/TypeScript repos, run that repo's typecheck and lint before pushing (`npx tsc --noEmit`, `npx eslint`). The script only syntax-checks `.js`.

## What it changes

- **Widget URLs:** `bwb1066.github.io/brand-concierge/widget/` → `bwb1066.github.io/brand-chat/widget/`, and `bwb1066/brand-concierge` → `bwb1066/brand-chat`.
- **File names:**
  - `brand-concierge.js` → `brand-chat.js`, `brand-concierge.css` → `brand-chat.css`, and `script[src*="brand-concierge"]` → `script[src*="brand-chat"]`.
  - These are skipped in a repo that vendors its own `brand-concierge.js` or `.css`, an older widget core such as the one in brother-usa or lordabbett. There those names refer to local files.
- **Code:**
  - `brand-concierge:message` → `brand-chat:message`.
  - `brand-concierge-trigger` → `brand-chat-trigger`, and the file `scripts/brand-concierge-trigger.js` is renamed with `git mv`.
  - `openBrandConcierge` → `openBrandChat`.
- **Text:** "Brand Concierge" → "Brand Chat".
  - The visible labels `'Ask the Brand Concierge'` (edmund-optics) and the analog-devices header's `'Brand Concierge'` action become "Ask AI".

**Left alone, and listed under "review" for a person to decide:**
- any other `brand-concierge` string, such as AEM block names, CSS classes and authored content;
- internal names like `conciergeSiteKey` and `ConciergeBubble`.

Renaming an AEM block folder would break authored pages.

**Safety:**
- A repo is skipped if a file it would edit has uncommitted changes, or if the pull can't fast-forward.
- Untracked files are never touched.
- Only the edited files go into the commit.

## Clones of the old widget repo

If a repo's `origin` is `bwb1066/brand-concierge` and it has no `widget/brand-chat.js`, it is a clone from before the move. **Do not `git pull` it.** The stub commit on `origin` deletes the whole widget.

With `--apply` the script makes the clone follow brand-chat instead:
- renames `origin` to `legacy`;
- adds `origin` = `bwb1066/brand-chat`;
- fast-forwards to `origin/main`.

If the clone has local commits that aren't on brand-chat, the fast-forward fails and the script says so. Merge `origin/main` by hand.

## Skills (`--skills`)

- Rewrites the same references in `~/.claude/skills`.
- Renames `apply-brand-concierge` to `apply-brand-chat`, along with its trigger asset.
- Backs up every edited file to `~/brand-chat-rename/skills-backup-<time>/`.
- Leaves alone:
  - `synced/` skills, which come from claude.ai and would be overwritten;
  - symlinked skills, which belong to their own repos and are updated by pulling them, e.g. `apply-visit-alerts` from `bwb1066/visit-alerts`.

## Afterwards

- Pull `bwb1066/brand-chat-config-ui` and `bwb1066/visit-alerts`; both were already updated.
- Add a line to the machine's Claude memory for the relevant projects. Something like: "Brand Concierge was renamed Brand Chat on 2026-12-04: repo bwb1066/brand-chat, widget bwb1066.github.io/brand-chat/widget/brand-chat.js, event brand-chat:message, skill apply-brand-chat; bwb1066/brand-concierge is a stub."
- Tampermonkey: scripts generated from now on load the new address. Already-installed ones need no change.
