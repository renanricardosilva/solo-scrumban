# Changelog

Format based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/); versions follow [SemVer](https://semver.org/).

## [2.8.0] — 2026-12-28

### Changed

- **The project handbook is standard:** every project has one, with the first edition at the first sprint closing and an update at every closing after that; the PO may opt out in the settings (`SKILL.md`, review steps in `references/ceremonies.md`, process templates in English and Portuguese, `references/evolution.md`). As an optional extra, it was missed in ar-saude-es for three sprints. Other closing extras, such as the portfolio, remain optional.

## [2.7.0] — 2026-12-27

### Added

- **Field diary** at the end-of-day wrap-up: Claude drafts a short account of the day (what happened, what surprised, what got in the way, what was decided) and the PO corrects or completes it. By default, a dated comment on the sprint's closing issue; read before the retrospective. From the chuva-es Sprint 8 retrospective, where the PO could not remember what had got in the way, while the issue comments recorded several small obstacles.
- Review templates in English (`review.md`) and Brazilian Portuguese (`revisao.md`).
- Experiment log entry for the diary, with a time box and a success criterion.

### Changed

- **Review and retrospective are formally separate:** the review looks at the product and holds the deliverables, the recipe test and the impact on the plan (`docs/reviews/`); the retrospective looks at the work and links to the review instead of repeating it (`docs/retrospectives/`). Changed in `SKILL.md`, `references/ceremonies.md` and the retrospective and process templates.

## [2.6.0] — 2026-12-26

### Changed

- **Recipe test as an outsider:** at the review, Claude runs the README in a clean clone, with a fresh environment, no credentials and no local data; what cannot be run there is recorded as not tested (`references/ceremonies.md`, Definition of Done in `SKILL.md`, `references/quality.md`). From the ar-saude-es Sprint 3 retrospective, where this test showed that the main download fetched 0 of 310 files for anyone without access to the project's cloud account.

### Added

- Practice listed as adopted in `references/evolution.md`.

## [2.5.0] — 2026-12-25

### Added

- **Discovery stage before Sprint 1** (`references/discovery.md`): problem, personas, user stories, state of the art, data feasibility, stated limits and design, in a time box of 2 to 3 working days, closed by a PO decision (go, adjust or back to stand-by). From chuva-es, the first project, where vision and stories were written, and ar-saude-es, where the step was skipped because nothing said when it happens.
- Discovery document template in English (`discovery.md`) and Brazilian Portuguese (`concepcao.md`).
- Experiment log entry in `references/evolution.md`, with the criterion to evaluate the stage in the next new project.

### Changed

- Sprint 1 planning requires a discovery closed with a "go"; the review says which user story moved forward (`references/ceremonies.md`).
- The new-project checklist runs discovery right after the project settings, before Sprint 1, and the README is written from it (`references/github.md`).

## [2.4.0] — 2026-12-19

### Added

- **Acceptance criteria checked at planning:** at selection, criteria written as plain bullets are converted to checkboxes; the planning ends with a check that every issue in the milestone has them (`SKILL.md` rule 4, planning steps 2 and 6 in `references/ceremonies.md`). From the ar-saude-es Sprint 2 retrospective, where two issues of the commitment reached their closing with plain bullets.
- Practice listed as adopted in `references/evolution.md`.

## [2.3.0] — 2026-12-19

### Added

- **Sprint closing extras**, an optional project setting: documents kept up to date at every sprint closing, such as a project handbook and the PO's portfolio (`SKILL.md`, review step in `references/ceremonies.md`, process templates in English and Portuguese). From the chuva-es Sprint 7 retrospective.
- **The PO's time in the calibration:** the end-of-day comment becomes `estimated · perceived · PO: time: why`, because in manager mode the points measure the pair's effort and hide the PO's (`SKILL.md`, wrap-up and retrospective in `references/ceremonies.md`, templates). From the chuva-es Sprint 7 retrospective, where three analysis issues came out far below their estimates.
- Both practices listed as adopted in `references/evolution.md`.

## [2.2.0] — 2026-12-14

### Added

- Access check before sprint planning (`SKILL.md`, planning inputs in `references/ceremonies.md`), from the Sprint 1 retrospective.
- This repository's own `docs/process.md` (project settings, Definition of Done, velocity history) and `docs/retrospectives/sprint-01.md`.

## [2.1.0] — 2026-12-14

### Changed

- Board conventions follow **GitHub's Kanban project template** as it comes: columns Backlog → Ready → In progress → In review → Done, and points in its **Estimate** field (previously Todo and a custom Points field).

### Added

- Board setup and usage guide in `references/github.md`: create from the template, name and visibility, WIP limit 1 in progress, link to the repository, workflows, auto-delete of merged branches, setting Estimate, views and a velocity chart.

## [2.0.1] — 2026-12-14

### Fixed

- `.gitattributes` keeps LF line endings in `.sh` files on every checkout, so `assets/scripts/create-labels.sh` runs in Git Bash on Windows.

## [2.0.0] — 2026-12-14

### Changed

- **Generic skill:** the user is the Product Owner; no personal references in the rules. The original projects (chuva-es, ar-saude-es) become the reference projects, presented in the README as the method's origin.
- Environment rules adapt to the user's OS, terminal and editor; one command per box stays universal.
- README rewritten for any user (why, what it does, getting started, origin).
- **Manager mode is the default** (maximum automation): Claude makes the changes locally and on GitHub; guided mode becomes the fallback when access is missing. Guardrails: PO decisions, merge only after the PO's go-ahead, ask before destructive actions, never handle secrets. Access check at the start of each session.

### Added

- **Project settings:** in the first session, Claude asks for the PO's name, conversation and artifact languages, environment, sprint cadence, operating mode and Python environment, and records them in the project's process doc (new "Project settings" section in both templates).

## [1.2.0] — 2026-12-14

### Changed

- Skill and repository renamed from `scrumban-projetos` to `solo-scrumban` (English name for a wider audience).
- Template folder `assets/templates/<lang>/.github/` renamed to `github/` (copied to `.github/` in each project).

### Added

- Python environment rule: one `.venv` per project at the repository root, activated at the start of every session, selected in VS Code, git-ignored, rebuilt rather than repaired; dependencies pinned in `requirements.txt` and `requirements-dev.txt` in the same commit as the install (`references/quality.md#python-environment`).
- `.venv` activation in the daily's first steps; `.venv` in the new-project checklist and in the Definition of Done.
- `uv` as a practice to try.

## [1.1.0] — 2026-12-14

### Changed

- Skill translated into English; Claude still talks to the user in pt-BR and writes artifacts in the repository's language.
- Issue and PR standards aligned with the real ones from chuva-es (#42 and #94): Conventional Commits titles; issue body with a one-line description and **acceptance criteria** as checkboxes, always ending with "merged into `main` through a reviewed PR"; lean PR body (summary, bullets with evidence, `Closes #N`).
- Labels: GitHub defaults (`enhancement`, `documentation`, `bug`) for the kind of work, plus `stretch`, `blocked`, `spike`, `adr`, `process`.
- Dependencies in GitHub's native Relationships (Blocked by / Is blocking).
- Milestones named `Sprint N - <goal>`, each with a closing issue.

### Added

- Templates in both pt-BR and en (`assets/templates/`).

## [1.0.0] — 2026-12-14

### Added

- First version, consolidated from the chuva-es method (sprints 1 to 6) and ar-saude-es (sprint 1): roles, 6-day cycle, planning poker, day-by-day plan, daily scrum, end-of-day wrap-up with calibration, review, retrospective, issue → branch → PR → squash flow, Definition of Done, ADRs.
- Interaction rules: one git command per box, one task at a time, PR text always delivered, PO decisions stay with the user.
- Guided and manager modes for GitHub.
- Templates (task, bug, spike, PR, milestone, process, retrospective, ADR) and a label script.
- Lessons learned and practices to try.
