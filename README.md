# solo-scrumban

A Claude skill (Agent Skills format) that encodes the working method of my data projects on GitHub: **Scrum adapted for a one-person team, plus a Kanban board**, with Claude as Scrum Master and me as Product Owner.

The method was born in [chuva-es](https://github.com/renanricardosilva/chuva-es) (sprints 1 to 6, Nov–Dec 2026) and carried over to [ar-saude-es](https://github.com/renanricardosilva/ar-saude-es). This skill is its portable version, for any new project, and it evolves at every retrospective.

## What the skill makes Claude do

- Run sprints as Scrum Master: planning with planning poker, daily scrum, end-of-day wrap-up with point calibration, review and retrospective.
- Leave product decisions with the PO, presenting options and a recommendation.
- Give git commands one per box, ready to paste into VS Code.
- Write issues and PRs to the standard — Conventional Commits titles, acceptance criteria as checkboxes, evidence in the PR body — and always deliver the PR text.
- Review code and docs for clean code, tests, evidence and reproducibility.
- Propose improvements to the method itself, one change at a time.

## Why

Working alone, it is easy to skip the parts of Scrum that make it work: a clear goal, honest estimates, inspection and adaptation. With an AI as Scrum Master, the ceremonies happen every session, velocity and calibration are measured, and every decision is recorded where a recruiter, a colleague or the next team can audit it.

## Layout

```
SKILL.md                    # core rules (what Claude reads first)
references/
  ceremonies.md             # script for each event
  github.md                 # board, labels, branches, commits, PRs, commands
  quality.md                # clean code, tests, docs, data practices, lessons learned
  evolution.md              # adopted practices, experiments, how the skill changes
assets/
  templates/pt-BR/          # issue, PR and milestone templates; process, retro and ADR docs
  templates/en/             # the same, in English
  scripts/create-labels.sh  # extra labels via gh
CHANGELOG.md
```

## Usage

- **Claude app:** upload the packaged `.skill` file (or this folder zipped) as a skill.
- **Claude Code:** copy this folder to `~/.claude/skills/solo-scrumban/` (all projects) or to `.claude/skills/solo-scrumban/` inside a repository.
- **New project:** ask Claude to "start project X with the solo-scrumban method"; it follows the checklist in `references/github.md#new-project`.

## Language

The skill is written in English. Claude talks to me in Brazilian Portuguese and writes project artifacts in the repository's language, using the pt-BR or en templates.

## Evolving

Every change goes through issue + PR in this repository and is recorded in the [CHANGELOG](CHANGELOG.md) (SemVer). See `references/evolution.md`.

## License

MIT.
