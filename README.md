# Brand Chat

AI-powered brand assistant that searches a configured domain and optional PDF vector store using the OpenAI Responses API. Deployable as a Supabase Edge Function with an embeddable frontend widget.

## Architecture

- **`supabase/functions/brand-chat`** — Main chat endpoint. Accepts `site_key` or inline config. Uses `web_search` (domain-restricted) and optionally `file_search` (vector store) tools.
- **`supabase/functions/brand-config`** — CRUD API for managing brand configurations.
- **`supabase/migrations`** — `brand_configs` table schema.
- **`widget/`** — Embeddable JS/CSS chat UI with settings panel (`brand-chat.js`, `brand-chat.css`).

## Setup

1. Link to your Supabase project: `supabase link --project-ref <ref>`
2. Set secrets: `supabase secrets set OPENAI_API_KEY=sk-...`
3. Push the database migration: `supabase db push`
4. Deploy functions: `supabase functions deploy brand-chat && supabase functions deploy brand-config`

## Usage

### API

```bash
curl -X POST https://<ref>.supabase.co/functions/v1/brand-chat \
  -H "Content-Type: application/json" \
  -H "apikey: <anon-key>" \
  -H "Authorization: Bearer <anon-key>" \
  -d '{"message": "tell me about your products", "site_key": "mybrand"}'
```

### Inline config (no database lookup)

```json
{
  "message": "what funds do you offer?",
  "config": {
    "domains": ["example.com"],
    "brand": "Example Corp",
    "vectorStoreId": "vs_abc123",
    "instructions": "Custom system prompt...",
    "contactUrl": "https://example.com/contact"
  }
}
```

### Widget embed

```html
<link rel="stylesheet" href="brand-chat.css">
<script type="module">
  import openChat from './brand-chat.js';
  document.querySelector('#chat-btn').addEventListener('click', () => openChat());
</script>
```

## Config fields

Stored in the `brand_configs` table and edited in the config UI (https://bwb1066.github.io/brand-chat-config-ui/).

**Identity and search**

| Field | Description |
|-------|-------------|
| `site_key` | Unique identifier for the brand (embeds pass it as `data-site-key`) |
| `brand_name` | Brand display name |
| `domains` | Domains the web search is restricted to |
| `open_search_context` | Short phrase that grounds open web search (e.g. "renting a car from Avis") |
| `vector_store_id` | OpenAI vector store ID for PDF search (optional) |
| `disable_citations` | Hide source citation cards in replies |

**Agent and prompt**

| Field | Description |
|-------|-------------|
| `instructions` | System prompt (auto-generated if empty) |
| `persona` | One-line persona (e.g. "friendly sales rep") |
| `audience_type` | B2C / B2B audience setting |
| `brand_expression` | Voice and tone sliders (formality, warmth, playfulness, energy, sophistication, boldness) |
| `response_length` | Preferred reply length |
| `product_advisory_context` | Product benefits, user needs and purchase drivers |
| `product_advisory_rules` | Business rules (what to prioritize or avoid) |
| `product_advisory_keywords` | Keywords to lean into, avoid or redirect |

**Chat UI**

| Field | Description |
|-------|-------------|
| `chat_title` | Chat window title (e.g. "Ask Lowell") |
| `initial_prompt` | Input placeholder / opening question |
| `contact_url` | URL for the "have a rep reach out" CTA |
| `contact_label` | Text for that CTA |
| `theme` | Fonts, colors and radius for the widget |

**Voice and avatar**

| Field | Description |
|-------|-------------|
| `voice_enabled` | Let users talk to the chat and hear spoken replies |
| `voice` | Text-to-speech voice |
| `heygen_avatar_id` | HeyGen avatar ID for the video avatar (optional) |

**Commerce**

| Field | Description |
|-------|-------------|
| `commerce_enabled` | Let the chat add catalog products to a shared quote/cart |
| `currency` | Catalog currency (e.g. USD) |
| `facet_hints` | Product attributes to filter on (e.g. diameter, coating) |
| `tool_desc` | Overrides the default MCP/agent tool description for the catalog |

## Claude Code skill: `brand-chat-rename`

`skills/brand-chat-rename/` patches repos for the Brand Concierge → Brand Chat rename (widget URL, event name, trigger file, Claude skills). To use it on another machine:

```sh
gh repo clone bwb1066/brand-chat ~/Documents/work/brand-chat
ln -s ~/Documents/work/brand-chat/skills/brand-chat-rename ~/.claude/skills/brand-chat-rename
```

Then ask Claude to run the Brand Chat rename, or run `python3 ~/.claude/skills/brand-chat-rename/scripts/brand_chat_rename.py --help`.
