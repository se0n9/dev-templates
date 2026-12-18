# CLAUDE.md — <repo>

<one-line purpose>
Context: <organisation / course / personal; who reads the results>

@.claude/explaining.md

## Question and deliverable
- Question this repo answers: <one question>
- Deliverable: <notebook / report / figure / tool / config> for <who>
- Done when: <measurable criterion, e.g. "classifier F1 >= 0.9 on the held-out set">

## Start of every session
1. Read PROGRESS.md: "Current status", "Next steps", "Failed approaches".
2. Read docs/glossary.md.
3. Run `git status` and `git log --oneline -5`.
4. Tell me in 3 lines what you understood and what you will do. Then start.

## Environment
- Machine: <where this runs>
- Data (read-only, NEVER commit): <absolute path>
- Env: <conda env / venv / container>
- Commands:
  - `<command>`: <what it does>

## Layout
- `notebooks/`: exploration, numbered `01_`, `02_`, ...; each runs top to bottom without errors
- `src/`: reusable functions, imported by notebooks and scripts
- `scripts/`: command-line runs that write to `results/`
- `results/`: small outputs only (csv < 1 MB, png); `results/README.md` names the script or notebook that made each file
- `docs/`: longer notes; each starts with a 3-line TL;DR

## Research rules
- Plan first for anything longer than about 30 minutes: steps, expected output, how to check it. Wait for my OK.
- Every result needs a check. Use the first one that is possible and say which:
  1. a reference (reference implementation, official docs, published numbers),
  2. a small case computed by hand,
  3. a sanity check (totals add up, units, value ranges, record counts).
- Never change a threshold, filter, or definition silently. Add it to PROGRESS.md "Changes" with old -> new and why.
- If something fails twice, stop. Report what you tried and the error. Do not keep trying variations.
- Write failed approaches and the reason into PROGRESS.md. Do not retry a listed failed approach without asking me.
- Do not present a result that you did not run. If code was not executed, say so.

## Coding rules
- Functions in `src/` have a docstring with inputs, units and output.
- Units in variable names where it matters: `power_w`, `size_gb`, `dur_s`.
- Fixed random seeds. Versions pinned in `environment.yml` or `requirements.txt`.
- Simple, readable code over clever code. Ask before adding a new dependency.

## Git rules
- Commit after each meaningful unit of work; one change per commit. Message: `<area>: <what>` in English.
- NEVER commit data, tokens, outputs that contain personal data, or files > 5 MB.
  The pre-commit hook in `.githooks/` blocks large files and data formats; do not bypass it with `--no-verify`.
- Work that may fail goes on a branch `try/<name>`.

## End of session
Run /wrap.
