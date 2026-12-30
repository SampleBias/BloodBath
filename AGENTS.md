# AGENTS.md — Blood Bath

Blood Bath is a Blood-native autonomous coding harness written in Blood (`package.blood`, entry `bloodbath.main`).

## Build & Verification Gates

Run all four Blood quality gates from the repository root before committing:

```sh
BLOOD_JOBS=2 blood check
BLOOD_JOBS=2 blood lint
BLOOD_JOBS=2 blood test
BLOOD_JOBS=2 blood build --release -o bloodbath
```

## Architecture

- `src/main.blood` handles CLI dispatch and the interactive REPL.
- `src/cli.blood`, `src/role.blood`, `src/headless.blood`: `bloodbath run` parser, `Implementer`/`Verifier` role enforcement (read-only `run_blood` allowlist), and `schema: 1` JSON report contract.
- `src/config.blood`: Dual-`.env` persistence (`~/.bloodbath/.env` + `<project>/.env`), Groq/OpenRouter/LM Studio profiles, Jev tiers, thinking effort rules.
- `src/client/`: OpenAI-compatible SSE streaming (`llm.blood`), wire types (`types.blood`), 6-hour cached provider catalogs (`catalog.blood`), and Jev 4-tier routing (`jev.blood`).
- `src/tools/`: All 22 non-Mesh Blood-native tools (`definitions.blood`, `executor.blood`, `files.blood`, `blood_tools.blood`, `lsp.blood`, `search_and_misc.blood`, `output_store.blood`).
- `src/lifecycle.blood`, `src/runner.blood`: UT lifecycle (4 Blood gates, temp-index git diff, 100-pt independent verifier subprocess, recovery/compaction loop).
- `src/project/`, `src/memory.blood`, `src/skills.blood`, `src/conversation.blood`, `src/compaction.blood`, `src/metrics.blood`, `src/requested_files.blood`, `src/shell.blood`.
- `src/ui/` contains the ANSI palette (`theme.blood`), responsive launch logo and scroll region (`header.blood`), streaming Markdown (`markdown.blood`), Thinking panel and `/reasoning` archive (`response.blood`), and framed prompt (`prompt.blood`).

## Invariants

- **Terminal theme** uses red for identity and actions, white for primary text, and grey for secondary text and borders. Keep redirected and headless output free of UI control sequences.
- **No Mesh**: Do not add Mesh worker/networking code, tools, flags, or environment variables.
- **Zero warnings**: `blood lint` must exit `0` with zero warnings and zero `unwired_export` findings.
