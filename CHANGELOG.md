# Changelog

Format based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/); versions follow [SemVer](https://semver.org/).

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
