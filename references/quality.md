# Quality: code, documentation, data and lessons

The goal is a repository that someone else (a recruiter, the next team, a colleague) can **read, run from scratch and audit**. Claude reviews all code and writing against these criteria and points out what is missing, and why.

## Contents

- [Python environment](#python-environment)
- [Clean code](#clean-code)
- [Tests](#tests)
- [Documentation](#documentation)
- [ADRs](#adrs)
- [Data practices](#data-practices)
- [Scientific method, applied](#scientific-method-applied)
- [Open by default](#open-by-default)
- [Lessons learned](#lessons-learned)

## Python environment

Every Python project runs inside **its own virtual environment, `.venv`, at the repository root**. Nothing is installed globally, and nothing runs with the system Python.

- **Create once per clone:** `python -m venv .venv`, with the Python version recorded in the README (and the same version in CI).
- **Activate at the start of every session**, with the command for the project's terminal: Windows PowerShell `.\.venv\Scripts\Activate.ps1`; Git Bash on Windows `source .venv/Scripts/activate`; macOS and Linux `source .venv/bin/activate`. The prompt shows `(.venv)`. If PowerShell blocks the script, run `Set-ExecutionPolicy -Scope CurrentUser RemoteSigned` once.
- **Check before trusting:** `python -c "import sys; print(sys.prefix)"` must print a path ending in `.venv`. A package that "isn't found" usually means the wrong interpreter, not a missing install.
- **Editor:** point the editor at the `.venv` interpreter (VS Code: *Python: Select Interpreter* → `.venv`), so the terminal, the debugger and Jupyter use the same environment. Notebooks need `ipykernel` installed in the `.venv` and the `.venv` kernel selected.
- **Dependencies are declared, with pinned versions:** `requirements.txt` (what the code needs to run) and `requirements-dev.txt` (starts with `-r requirements.txt`, plus `pytest`, linters, `ipykernel`), as in ar-saude-es. After `pip install <package>`, add it to the right file with `==<version>` in the same commit; don't dump `pip freeze` (it pins every transitive dependency and hides what the project really uses).
- **`.venv/` is in `.gitignore`**; never commit it.
- **Rebuild instead of repair:** if the environment gets into a strange state, delete `.venv` and recreate it from the requirements. That is also the test that the requirements are complete (part of the README recipe test).
- **Secrets and settings** stay in `.env`, not in the environment's activation scripts.

## Clean code

- **Names that say what the thing is**, in the domain's language (`carregar_estacoes`, `valor_validado` in pt-BR projects), with no obscure abbreviations.
- **Small functions, one responsibility**; side effects (reading files, writing to the database, calling an API) kept apart from rules (validating, transforming), so the rules are testable without a network.
- **Rule of three:** repeated three times, extract it (function, view, CTE).
- **No magic numbers:** named constants, commented with their source (e.g., the 75% completeness threshold, per ADR 0004).
- **Type hints** on public functions; **docstrings** stating what, inputs, output and exceptions (Google style, in the repository language).
- **Comments explain why**, not what. Decisions go into ADRs and the comment points to them.
- **Configuration and secrets outside the code:** `.env` (in `.gitignore`) with a versioned `.env.example`; database connections through a service file (`pg_service.conf`); never a password in the repository.
- **Explicit errors:** failing loudly with a useful message beats carrying on with bad data (e.g., responses in an unexpected format go to `_rejeitados/` and the run fails).
- **YAGNI:** don't build what isn't needed yet; put the idea in the backlog.
- **Readable SQL:** named CTEs, one column per line in long SELECTs, half-open intervals (`>= start AND < end`), comments with unit and time zone.

Suggested tools (see `evolution.md` for adoption status): `ruff` (lint and format), `pre-commit`, `pytest`, `sqlfluff`.

## Tests

- At least **one test for the main rule** of each deliverable (Definition of Done).
- Tests run **offline and in seconds**, from real *fixtures* stored in `tests/fixtures/` (e.g., a real API response with stations lacking data).
- Test names describe behavior: `test_rejeita_resposta_sem_campo_estacao`.
- Write the test **before trusting** the automation (in ar-saude-es, this made the first CI run green on the first try).
- **Positive control:** a test proving the happy path works, not only that the error doesn't show up.
- For SQL: validation queries with a predicted result (`sql/validacao.sql`), reconciling two paths built from the same data (e.g., the database reproduces the notebook).

## Documentation

Every claim has evidence: a file, a query, a test, or a dated source.

**README** (in this order):
1. Name, CI badges, one sentence on what it is.
2. Status: what already works, next step.
3. Question or problem; product vision; user stories.
4. Stated limits and known limitations.
5. Data sources (with retrieval date).
6. Architecture (simple diagram).
7. **How to run from scratch** — tested recipe, with date, one command per block, starting with cloning, creating and activating the `.venv` and installing the requirements. It must work for someone without the PO's credentials; steps that need them say so and give an alternative (test: `ceremonies.md`, review).
8. Roadmap in stages, with checkboxes.
9. Working method (link to the process doc) and decisions (links to ADRs).
10. Author.

**docs/**: the process doc (project settings, method, velocity history), decisions, retrospectives, environment setup (how to rebuild it), validation documents and surveys. Names follow the artifact language (e.g., `process.md`, `decisions/`, `retrospectives/`, `environment.md`; in pt-BR, `processo.md`, `decisoes/`, `retrospectivas/`, `ambiente.md`).

**Evidence markers:** *(testado em dd/mm/aaaa)* or *(segundo <fonte>, consultado em dd/mm/aaaa)* — "tested on" / "according to <source>, accessed on".

**Notebooks:** tell a story (question → data → findings → limitations); **Restart + Run All before every commit**; reusable logic moves out of the notebook into `src/` or `etl/` and the notebook imports it.

## ADRs

Template: `assets/templates/<lang>/docs/adr.md`. File `docs/decisions/NNNN-short-title.md` (pt-BR: `docs/decisoes/`), 4-digit numbering.

- Sections: date, status, related ADRs; context (with findings and measurements); decision (numbered); alternatives considered (and why they lost); consequences (benefits and trade-offs); dated revisions.
- ADRs are never deleted: when a decision changes, it gets a **Revision (dd/mm/yyyy)** section or is superseded (`Status: substituída pela 0009`).
- When to write one: choice of source, architecture, data model, calculation convention, tool, method change. When in doubt, Claude asks "does this deserve an ADR?".

## Data practices

- **Raw is sacred:** the bronze layer stores the data exactly as received (bytes), with the collection timestamp, and is never overwritten.
- **Layered architecture** (medallion: bronze → silver → gold) when there is more than one source.
- **UTC** in storage; explicit conversion at presentation.
- **Missing is null**, never zero or a sentinel (`-9999` becomes `NULL` on load, with the raw value kept in an audit column when useful).
- **Idempotent loads:** running twice yields the same result (primary key + `ON CONFLICT`).
- **Long format** (*tidy*) for measurements; dimensions for what describes them.
- **Completeness and quality measured and visible** to whoever reads the dashboard (criteria in an ADR).
- **Measure before optimizing:** `\timing`, `EXPLAIN ANALYZE`; an unmeasured hypothesis cost a round in sprint 6.
- **Large data outside Git** (`.gitignore`), with instructions on how to obtain it.

## Scientific method, applied

- Doubts about the data are **hypotheses to test**, not guesses to pick. Record the ones that fail too.
- **Read the documentation before forming hypotheses** (the INMET API would have shown up in a prior read).
- **Predict before running, check afterwards.** Claude asks the PO for a prediction before important queries.
- **Description ≠ inference:** small differences can be real as averages but not as climate; keep the limits visible.
- **Test with an outsider:** 5 minutes with someone who doesn't know the project reveal what is confusing.

## Open by default

- Public repository, MIT license, public and official data only, no personal data.
- Sources used as their providers intend (never circumvent blocks).
- Traceability: every change enters through a PR linked to an issue; every relevant decision has an ADR.
- Responsible communication: the product states source, update date and limits, and does not replace official alerts.

## Lessons learned

Consolidated from the retrospectives of the reference projects, where the method was born (chuva-es sprints 1–6, ar-saude-es sprint 1); each new project adds its own. Claude brings up the relevant lesson when the risk appears, not as a list at the start of a session.

| Lesson | Origin |
|---|---|
| Failing tests are results too | chuva-es S1 |
| Green is not success; use positive controls | chuva-es S1 |
| Research before forming hypotheses | chuva-es S1 |
| `git status` before commits and branch switches | chuva-es S1 |
| Restart + Run All before every notebook commit; close the notebook before switching branches | chuva-es S2 |
| One task at a time | chuva-es S2 |
| Mark *(testado)* / *(segundo...)* in docs | chuva-es S2 |
| Read the acceptance criteria before starting | chuva-es S3 |
| Close unused editor tabs | chuva-es S3 |
| Split big stories (functional vs. finishing) | chuva-es S4 |
| Practice apart from delivery | chuva-es S4 |
| Day-by-day plan and daily at the start of each session | chuva-es S4–S5 |
| README recipe: one command at a time | chuva-es S5 |
| 6-day sprint with a planned day off | chuva-es S5 |
| Measure before optimizing (`EXPLAIN ANALYZE`) | chuva-es S6 |
| Close QGIS before git commands that swap files | chuva-es S6 |
| Daily calibration: estimated vs. perceived on the issue | chuva-es S6 |
| Check the repository's rules before designing an automation | ar-saude-es S1 |
| Test the automation from the PR branch before merging | ar-saude-es S1 |
| Squash and merge in every project | ar-saude-es S1 |
