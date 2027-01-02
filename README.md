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

- [Blood v0.0.30](https://github.com/anomalyco/blood/releases/tag/v0.0.30), pinned in [package.blood](package.blood). See the [Blood version log](#blood-version-log) for upgrade history.
- Clang and LLD on `PATH`. Use Clang 16+ on x86-64 and Clang 18+ on Linux or macOS arm64. Apple Clang 17+ also works on macOS arm64.
- An API key for **Groq** or **OpenRouter**, or a local **LM Studio** server

## Install

Follow [Blood’s setup instructions](https://github.com/anomalyco/blood#get-started) first. If you already have v0.0.28, run `blood toolchain install 0.0.30` to keep both versions installed. Unset `BLOOD_TOOLCHAIN` if it overrides the project pin.

```sh
export PATH="$HOME/.blood/bin:$PATH"
git clone https://github.com/SampleBias/BloodBath.git
cd BloodBath
./install.sh
```

`install.sh` fetches the dependencies in [package.lock](package.lock), runs `blood check` and `blood test`, and installs `bloodbath` to `~/.local/bin/bloodbath`. To upgrade an existing checkout, pull the changes and rerun `./install.sh`.

If Blood warns that your Clang version can miscompile optimized loops, select another supported compiler with `BLOOD_CC=/path/to/clang ./install.sh`.

You can also build in place with the locked dependencies.

```sh
blood pkg fetch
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

## Blood version log

| Date | Blood toolchain | Changes in Blood Bath |
| --- | --- | --- |
| 2027-01-01 | [v0.0.30](https://github.com/anomalyco/blood/releases/tag/v0.0.30) | Pinned the compiler and updated all seven locked packages. Added the `std.os.Libc` service required for terminal sizing and raw shell input. Diagnostic help now follows the default Blood installation. |
| 2026-12-30 | [v0.0.28](https://github.com/anomalyco/blood/releases/tag/v0.0.28) | Initial dependency lock. The compiler version was unpinned. |

For each toolchain upgrade, follow `blood guide upgrading`, update `package.blood` and `package.lock` together, and run the [four verification commands](AGENTS.md#build--verification-gates). Add the new version and any required migration steps at the top of this log.

## License

[LICENSE](LICENSE)
