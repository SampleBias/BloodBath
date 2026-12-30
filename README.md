# Blood Bath

![Blood Bath's red block lettering, white tagline and grey session details](assets/bloodbath-launch.png)

**a coding harness bathed in Blood**

Blood Bath is a terminal coding agent written in [Blood](https://github.com/anomalyco/blood) for building Blood projects. It is a Blood-native port of [Vybrid](https://github.com/SampleBias/vybrid) without Mesh.

## What It Does

- **Runs Blood natively**: Checks, lints, tests, builds, inspects manifests, explains compiler diagnostics, and queries `blood lsp --stdio`.
- **Streams from your choice of model**: Supports **Groq**, **OpenRouter**, and local **LM Studio**, with optional Jev 4-tier routing (`prep`, `code`, `code-hard`, `quick`).
- **Verifies its own changes (`--ut`)**: Runs all four Blood gates (`check`, `lint`, `test`, `build`), diffs the working tree, and spawns an isolated read-only verifier to score the change before accepting.
- **Remembers your project**: Keeps per-project memory (`MEMORY.md`), docs (`.bloodbath/docs.md`), a root project map (`index.md`), and reusable `SKILL.md` skills.

## Requirements

- [Blood](https://github.com/anomalyco/blood) toolchain (`v0.0.28+`) with Clang 16+ and LLD on `PATH`
- An API key for **Groq** or **OpenRouter**, or a local **LM Studio** server

## Install

```sh
git clone https://github.com/SampleBias/BloodBath.git
cd BloodBath
./install.sh
```

`install.sh` locks dependencies, runs `blood check` and `blood test`, and installs `bloodbath` to `~/.local/bin/bloodbath`.

To build in place instead:

```sh
blood pkg lock
blood build --release -o bloodbath
```

## Quick Start

Start an interactive session:

```sh
bloodbath
```

Type `/menu` on first launch to pick a provider and save your API key.

The red logo stays at the top of supported interactive terminals while replies, commands and tools scroll below it. The full logo fits at 66 columns by 22 rows. Smaller windows use a compact title, and windows below 34 columns or 14 rows scroll normally. Resizing takes effect during streaming or at the next prompt.

Some terminals only save lines to scrollback when the entire window scrolls. Set `BLOODBATH_PIN_HEADER=false` in your shell or either `.env` file to use normal scrollback. `NO_COLOR=1`, `TERM=dumb` and redirected output disable styling and pinning. The terminal controls the font.

Run a single task headlessly:

```sh
bloodbath run "Fix the failing tests in src/"
```

Run a task with the full quality-gate and independent verifier lifecycle:

```sh
bloodbath run --ut --report report.json "Add CLI validation tests"
```

Headless exit codes: `0` finished (or accepted under `--ut`), `1` error or rejected, `2` usage or config error, `3` blocked.

## Interactive Commands

| Command | Purpose |
| --- | --- |
| `/menu` | Configure providers, API keys, models, Jev tiers, Blood LSP, docs, and memory |
| `/model [id]` | Browse the active Groq or OpenRouter catalog, or set a model by ID |
| `/provider <name>` | Switch between `groq`, `openrouter`, and `lmstudio` |
| `/think <level>` | Set thinking effort (`default`, `low`, `medium`, `high`) |
| `/jev <on\|off>` | Toggle Jev 4-tier routing |
| `/ut <task>` | Run a task through all 4 Blood gates and the independent verifier |
| `/review [focus]` | Audit the current working-tree diff with the read-only verifier |
| `/reasoning` | Show the full reasoning trace from the last turn |
| `/status` | Show active provider, model, context usage, and session tokens |
| `/compact` / `/clear` | Compact or clear the conversation |
| `/index [refresh]` | Read or regenerate `index.md` |
| `/docs [add <text>\|clear]` | Manage `.bloodbath/docs.md` |
| `/memory [search\|remember]` | List, search, or save project memory notes |
| `/dream` | Consolidate recent session transcripts into `MEMORY.md` |
| `/skills [name]` | List or inspect `SKILL.md` skills |
| `/lsp <on\|off>` | Toggle `blood lsp --stdio` |
| `!` / `!<cmd>` | Enter shell mode or run a command with live output. Use `!cd` to change directories |
| `exit` | Quit Blood Bath |

## Choosing models and Jev tiers

Open `/menu` and choose **2 Groq** or **3 OpenRouter**. Choose **2** for the direct model or **4** to pick a model for each Jev tier. **3** switches routing on or off independently of your choices.

Jev walks through **prep** for planning and review, **code** for edits and tests, **code-hard** for complex changes, and **quick** for short requests. Each step shows the current model and the same searchable catalog. Enter a row number or a model ID to select it. Press **Enter** to keep a tier or type **q** to discard the entire edit. Blood Bath saves the choices together after the fourth tier.

| In the picker | Action |
| --- | --- |
| `c` | Browse categories by number or name |
| `b` / `t` / `a` | Show coding models, models with known tool support, or all models |
| `/deepseek` / `/` | Search within the current list or clear the search |
| `n` / `p` / `g 3` | Go forward, back, or to page 3 |
| `i 3` | Inspect model 3, including its full ID, context and output limits |
| `f` | Show free text models on OpenRouter |
| `r` / `?` | Refresh the catalog or show picker help |

The default order favors coding models with tool support and room for the configured context. It uses available coding scores and [OpenRouter’s Programming shortlist](https://openrouter.ai/docs/api/api-reference/models/list-all-models-and-their-properties). Choose **c → Programming** for OpenRouter’s own usage order. **b** also includes dedicated coding models outside that shortlist.

Set `GROQ_API_KEY` to load [Groq’s active models](https://console.groq.com/docs/models). Blood Bath groups them locally using the returned metadata and model IDs. The picker keeps specialist models visible and warns before saving one without a chat endpoint.

Lists are cached for six hours. If a refresh fails, the picker labels saved data, configured IDs or offline examples. You can still type a model ID.

## Configuration

Copy `.env.example` to `~/.bloodbath/.env` for global defaults, or `<project>/.env` for project-specific settings.

Precedence: **shell environment > project `.env` > `~/.bloodbath/.env`**.

## Local benchmarks

Run `BLOOD_JOBS=2 blood bench --samples 11` to measure conversation selection, chat request encoding, stream decoding and numbered file ranges. The fixtures run offline. The times exclude provider and network latency.

## License

[LICENSE](LICENSE)
