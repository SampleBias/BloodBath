---
name: blood-compile-fix-loop
description: Diagnose and repair Blood compiler check, ownership, effect, and lint failures with minimal verified edits.
---

# Blood Compile-Fix Loop

Use this workflow whenever `blood check`, `blood lint`, or `blood test` fails on a Blood package.

## Steps

1. Run `run_blood` with `subcommand: "check"` (`use_json: true`) to capture the root diagnostic(s). Fix parse errors first before chasing downstream `unbound_name` reports.
2. Call `explain_blood_diagnostic` on unfamiliar rejection codes (`moved_read_param`, `view_escapes`, `unhandled_failure`, `missing_provider`, `convention_mismatch`, `invalid_copy`, `unwired_export`).
3. Inspect only the failing definition with `read_file` (`symbol: "<fn_name>"` or a tight `start_line`/`end_line` range).
4. Apply the smallest idiomatic fix with `edit_file`:
   - Parameters default to read borrows: `.clone()` when storing/returning, or mark `move` at signature and call site.
   - Use `if x is .Some(v)` instead of `if let`.
   - Name expected error types explicitly in `catch { ... }` arms (avoid wildcard `_ =>` silent catches).
   - Provide required services at root boundaries (`provide { std.sys.Host, tls.Unaudited, ... }`).
5. Re-run all four Blood gates (`check`, `lint`, `test`, `build`) until all pass with zero warnings.
