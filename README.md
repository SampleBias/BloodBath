# Blood Bath

```
 ,---.   ,-.    .---.   .---.  ,'|"\     ,---.     .--.  _______ .-. .-. 
 | .-.\  | |   / .-. ) / .-. ) | |\ \    | .-.\   / /\ \|__   __|| | | | 
 | |-' \ | |   | | |(_)| | |(_)| | \ \   | |-' \ / /__\ \ )| |   | `-' | 
 | |--. \| |   | | | | | | | | | |  \ \  | |--. \|  __  |(_) |   | .-. | 
 | |`-' /| `--.\ `-' / \ `-' / /(|`-' /  | |`-' /| |  |)|  | |   | | |)| 
 /( `--' |( __.')---'   )---' (__)`--'   /( `--' |_|  (_)  `-'   /(  (_) 
(__)     (_)   (_)     (_)              (__)                    (__)     
```

**A coding harness bathed in Blood.**

Blood Bath is a complete Blood-language port of [Vybrid](https://github.com/SampleBias/vybrid) (all non-Mesh features), built natively in [Blood](https://github.com/anomalyco/blood) for developing Blood projects, styled in an all-red terminal palette from launch screen to streamed Markdown.

## Features

- **All-red terminal UI**: Dripping-letter launch screen, crimson/scarlet/blood-red streaming Markdown renderer, boxed `╭─ Thinking ─╮` panel with `/reasoning` archive, framed status-bar prompt with context-usage ring, and interactive `/menu`.
- **Multi-provider SSE streaming**: Native streaming over Blood's `pkg/http` + `tls.Unaudited` supporting **Groq**, **OpenRouter**, and **LM Studio**, with `reasoning_content` / `reasoning_summary`, `x_groq.usage`, rate-limit header tracking, and prompt-cache-safe requests.
- **Jev 4-tier routing**: Automatic `prep` / `code` / `code-hard` / `quick` model selection via OpenRouter Decisions with confidence floor (`0.45`), local heuristic fallback, `direct` fast-path when all tiers match, and length/rate-limit replacement routing.
- **22 Blood-native tools**:
  - Blood toolchain: `run_blood` (with `--json` diagnostic summarizer for `check`/`lint`), `explain_blood_diagnostic`, `blood_metadata`, `blood_project_snapshot`, `blood_lsp_query` (`blood lsp --stdio` JSON-RPC client with `blood map/show` fallback).
  - Files & code: `read_file` (`.blood` outline mode, brace-matched symbol extraction, mtime cache), `read_multiple_files`, `create_file`, `create_multiple_files`, `edit_file`, `create_project_structure`, safe `O_NOFOLLOW` `.blood` preloader.
  - Navigation, memory & automation: `enhanced_grep` (`pkg/regex`), `execute_bash_command`, `read_project_index`, `generate_project_index`, `list_memory`, `read_memory`, `search_memory`, `google_search` (SerpAPI), `get_current_todo_items`, `mark_todo_complete` (advisory flock), and `run_independent_review`.
- **UT Lifecycle & Independent Verifier (`--ut` / `/ut`)**:
  - Temporary-index git snapshot and diff (includes untracked `.blood` files without touching your staging area).
  - 4 Blood quality gates (`blood --json check`, `blood --json lint`, `blood test`, `blood build`) with up to 2 automatic repair passes.
  - Isolated read-only `bloodbath run --role verifier` subprocess restricted to 7 read-only tools and a non-rewriting `run_blood` allowlist, scored on a 100-point rubric (`ACCEPT >= 90` with zero Critical/High blockers).
- **Persistent project state**: Per-project `MEMORY.md`, `topics/`, `transcripts/*.jsonl` with flock-protected `autoDream` consolidation, `.bloodbath/docs.md`, root `index.md`, `SKILL.md` discovery, sticky-floor conversation windowing with pinned task messages, JSONL compaction archives, and optional JSONL metrics ledger.
- **Headless contract (`bloodbath run`)**: Non-interactive CLI with `schema: 1` JSON `--report` and deterministic exit codes (`0` finished/accepted, `1` error/rejected, `2` usage/config error, `3` blocked).

## Requirements

- Blood toolchain (`v0.0.28` or compatible) with Clang 16+ / LLD on `PATH`
- One configured LLM provider: Groq (`GROQ_API_KEY`), OpenRouter (`OPENROUTER_API_KEY`), or local LM Studio (`LM_STUDIO_MODEL`)

## Build & Install

```sh
# Build locally
blood pkg lock
blood check && blood lint && blood test
blood build --release -o bloodbath

# Or install to ~/.local/bin/bloodbath
./install.sh
```

## Usage

```sh
# Interactive all-red Blood Bath session
bloodbath

# Headless one-shot task (argument or stdin)
bloodbath run "Inspect src/main.blood and fix any lint warnings"
bloodbath run --ut --report report.json "Add unit tests for the config parser"
bloodbath run --role verifier --report review.json < audit_packet.txt

# Version and help
bloodbath --version
bloodbath --help
```

### Interactive Commands

| Command | Action |
|---|---|
| `/menu` | Open all-red interactive settings menu (providers, keys, catalogs, Jev, Blood LSP, SerpAPI, docs, memory) |
| `/model <id>` | Change active model and persist to `.env` |
| `/provider <groq\|openrouter\|lmstudio>` | Switch active LLM provider |
| `/think <default\|low\|medium\|high>` | Set reasoning effort |
| `/jev <on\|off>` | Toggle Jev 4-tier model routing |
| `/ut <task>` | Run task through full Blood UT lifecycle (4 gates + independent Verifier) |
| `/review [focus]` | Run isolated read-only Verifier against current working-tree diff |
| `/reasoning` (`/o`) | Display reasoning trace from the last turn |
| `/compact` / `/clear` | Compact conversation (with JSONL archive) or clear history |
| `/status` | Show provider, model, thinking level, context ring, and token totals |
| `/index [refresh]` | View or regenerate root `index.md` |
| `/docs [add <text>\|clear]` | Manage `.bloodbath/docs.md` |
| `/memory [search <pat>\|remember <fact>]` | Inspect, search, or append to project memory |
| `/dream` | Run `autoDream` transcript consolidation immediately |
| `/skills [name]` | List or inspect discovered `SKILL.md` skills |
| `/lsp <on\|off>` | Toggle `blood lsp --stdio` integration |
| `!` / `!<cmd>` | Toggle persistent shell mode or run one shell command (supports `!cd <dir>`) |

## Configuration

Copy `.env.example` to `~/.bloodbath/.env` (global) or `<project>/.env` (project override). Precedence is `shell environment > project .env > ~/.bloodbath/.env`.

## License

See [LICENSE](LICENSE).
