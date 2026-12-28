# Evolving the method and the skill

## How the skill changes

1. **Origin:** every change comes from data (a retrospective, a repeated stumble, a metric) or from a state-of-the-art practice proposed as an experiment.
2. **Proposal:** at the retrospective, Claude asks "should any change from this sprint become a rule of the skill?" and drafts it: the passage, the file, the reason and the originating sprint.
3. **Decision:** the PO's. Without approval, the idea stays in this file as "to try".
4. **Delivery:** issue + PR in the skill repository (same flow as the projects), `CHANGELOG.md` updated, SemVer version:
   - **patch** (1.0.x): fixes to wording, examples, commands;
   - **minor** (1.x.0): new rule, template or practice;
   - **major** (x.0.0): change to roles, the sprint cycle or the Definition of Done.
5. **Rollout:** ongoing projects adopt the change in the next sprint; each project's process doc records any local difference.

Limit: **at most one new experiment per sprint**, with a time box (usually one sprint) and a success criterion defined upfront. Methods change well when they change a little at a time.

## Metrics that feed the evolution

| Metric | Where | What for |
|---|---|---|
| Velocity (planned vs. delivered) | process doc | capacity for the next sprint |
| Points per session | retrospective | daily projection and planning |
| Calibration (estimated vs. perceived) | issue comments → retro | tune the poker; find underestimated kinds of work |
| Retro promises kept | next retrospective | know whether changes stick |
| Added scope | retrospective | spot optimistic planning or frequent discovery |
| Cycle time per issue (to try) | board dates | see where work waits |

## Practices: adopted and to try

References: Scrum Guide (2020), Kanban Guide (2020), Conventional Commits 1.0, SemVer 2.0, Keep a Changelog, ADRs (Michael Nygard; MADR format), Diátaxis (documentation), Lean Inception (Paulo Caroli), proto-personas (Lean UX, Jeff Gothelf) and CRISP-DM's business understanding (discovery), Clean Code / Refactoring (Martin, Fowler), data engineering practices (layers, idempotency, data contracts).

### Adopted

| Practice | Since |
|---|---|
| Sprint with goal, commitment and stretch (`stretch`) | chuva-es S3 |
| Fibonacci planning poker; velocity at the retro | chuva-es S3 |
| Day-by-day plan; daily at the start of each session | chuva-es S4–S5 |
| 6-day sprint (Mon–Sat) with a planned day off | chuva-es S5 |
| End-of-day wrap-up with calibration on the issue | chuva-es S6 |
| Issue → branch → Conventional Commits → PR (`Closes #N`) → squash | chuva-es S1 |
| Issue and PR titles in Conventional Commits; acceptance criteria as checkboxes | chuva-es |
| Native issue dependencies (Blocked by / Is blocking) | chuva-es |
| ADRs with dated revisions | chuva-es S1 |
| Written retrospective in the repository | chuva-es S1 |
| Review and retrospective as separate events, one document each | chuva-es S8; skill v2.7.0 |
| Field diary at the end-of-day wrap-up; under evaluation (see the experiment log) | chuva-es S8; skill v2.7.0 |
| CI with pytest and `main` protected by a ruleset | ar-saude-es S1 |
| README recipe tested from scratch | chuva-es S3 |
| Recipe test as an outsider: clean clone, no credentials, no local data | ar-saude-es S3; skill v2.6.0 |
| One `.venv` per project; pinned `requirements.txt` / `requirements-dev.txt` | ar-saude-es; skill v1.2.0 |
| Project settings recorded per project; skill usable by any PO | skill v2.0.0 |
| Board from GitHub's Kanban template (Ready, In review, Estimate) with WIP limit 1 in progress | skill v2.1.0 |
| Project handbook, updated at every sprint closing (optional in v2.3.0, standard since v2.8.0) | chuva-es S7; ar-saude-es S4 |
| Other sprint closing extras, optional: portfolio | chuva-es S7; skill v2.3.0 |
| PO's time recorded apart in the calibration (manager mode) | chuva-es S7; skill v2.3.0 |
| Access check before sprint planning; automatic deletion of merged branches | solo-scrumban Sprint 1 (v2.2.0) |
| Acceptance criteria checked as checkboxes at planning, for the whole commitment | ar-saude-es S2; skill v2.4.0 |
| Discovery before Sprint 1 (personas, stories, state of the art, data check, design), closed by a PO decision; under evaluation in the next new project (see the experiment log) | vision and stories: chuva-es S2; as a stage: skill v2.5.0 |

### To try (proposals; PO decides)

Each with the problem it solves and a success criterion. Claude proposes at most one per retrospective, when the problem shows up.

| Practice | Problem it solves | Experiment and criterion |
|---|---|---|
| **Explicit Product Goal** (Scrum Guide 2020) in the README | Good sprints that don't add up to a clear destination | One sentence above the roadmap; at the review, say how much the sprint moved toward it. Success: the PO uses it to cut scope at least once. |
| **Cycle time and work item age** (Kanban Guide) | Point calibration alone doesn't show waiting | Record start and end dates; at the retro, the 2 slowest issues and why. |
| **Throughput forecasting / Monte Carlo** | Points still vary a lot on new kinds of work (QGIS, Power BI) | After 10 sprints, compare the item-based forecast with the point-based one. |
| **`ruff` + `pre-commit`** | Formatting and lint depend on manual review | Set it up in one project; success: zero style comments in the sprint's reviews. |
| **Data schema validation** (pandera or SQL tests) | A source layout change silently breaks the load | One contract for the main source; success: the break shows up as a red test. |
| **YAML issue forms** (`.github/ISSUE_TEMPLATE/*.yml`) | Forgotten fields in issues | Convert the task template; success: issues always have criteria. Caveat: forms lose free Markdown editing. |
| **Sprint burn-up chart** | Daily projection done only in one's head | Simple chart at the retro (points delivered per day vs. commitment). |
| **Varied retro formats** (4Ls, Starfish, Mad-Sad-Glad) | Repetitive retros after many sprints | A different format every 4 sprints, keeping the file's fixed sections. |
| **Diátaxis for docs** (tutorial, how-to, reference, explanation) | `docs/` growing without a map | An index in `docs/README.md` classifying each document. |
| **`uv`** (environment and lock file in one tool) | `pip` + hand-pinned requirements don't lock transitive dependencies | Try in a new project; success: environment rebuilt identically on another machine with one command. |
| **Docker / devcontainer** | Environment hard to rebuild on another machine | When a third person (e.g., a colleague) needs to run the project. |
| **Releases with tags and a CHANGELOG** | Public deliveries without milestones | Tag `vX.Y.Z` at the end of each roadmap stage. |

## Experiment log

| Sprint | Project | Experiment | Result | Decision |
|---|---|---|---|---|
| Sprint 0 | next new project | Discovery stage, time box of 2 to 3 working days | Pending. Success: closed within the time box, at least one persona confirmed by a real conversation, and at least one change of scope, source or design made because of it | Pending: PO, at the Sprint 1 retrospective |
| Sprint 9 | chuva-es | Field diary, one entry per session, for one sprint | Pending. Success: an entry in every session, up to 5 minutes each, and at least one retro answer that came from the diary and not from memory | Pending: PO, at the Sprint 9 retrospective |
