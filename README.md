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
| `/model <id>` | Switch the active model |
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

## Configuration

Copy `.env.example` to `~/.bloodbath/.env` for global defaults, or `<project>/.env` for project-specific settings.

Precedence: **shell environment > project `.env` > `~/.bloodbath/.env`**.

## Local benchmarks

Run `BLOOD_JOBS=2 blood bench --samples 11` to measure conversation selection, chat request encoding, stream decoding and numbered file ranges. The fixtures run offline. The times exclude provider and network latency.

## License

[LICENSE](LICENSE)
