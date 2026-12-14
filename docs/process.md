# Working process

How this repository is run: the skill follows its own method — Scrum adapted for one person, with a Kanban board in GitHub Projects (GitHub's Kanban template: Backlog → Ready → In progress → In review → Done). See [`SKILL.md`](../SKILL.md) for the full method.

## Project settings

- **Product Owner:** Renan Ricardo Silva
- **Conversation language:** Brazilian Portuguese
- **Artifact language** (issues, PRs, commits, docs): English
- **Environment:** Windows · PowerShell · VS Code
- **Sprint:** up to six working days, Monday to Saturday; day off: Sunday; planning: first session of the sprint
- **Operating mode:** manager (Claude executes locally and on GitHub)
- **Python environment:** none (the repository has no Python code)

## Roles

- **Product Owner and developer:** Renan Ricardo Silva.
- **Scrum Master and developer:** Claude.

## Board

[solo-scrumban project](https://github.com/users/renanricardosilva/projects) (GitHub's Kanban template), with points in the Estimate field and a WIP limit of 1 in progress. Merged branches are deleted automatically.

## Definition of Done

An issue is only done when:

- every acceptance criterion has been checked and ticked;
- the skill passes the Agent Skills validator (`quick_validate.py`);
- the CHANGELOG records the change, with the SemVer version;
- the work is merged into `main` through a reviewed PR.

## Velocity history

| Sprint | Period | Planned | Delivered | Sessions | Pts/session |
|--------|--------|---------|-----------|----------|-------------|
| 1 | 12/14/2026 | 6 (+3 added: #5) | 9 (#1, #2, #5) | 1 | 9 |
