# solo-scrumban

A Claude skill (Agent Skills format) that turns Claude into the **Scrum Master** of your solo projects on GitHub. You are the **Product Owner**; Claude runs the ceremonies, keeps the board honest, reviews your work and never makes product decisions for you.

**Scrum adapted for a one-person team + a Kanban board**, with GitHub as the single source of truth: issues with acceptance criteria, sprints as milestones, PRs with evidence, retrospectives and decisions written into the repository.

## Why

Working alone, it is easy to skip the parts of Scrum that make it work: a clear goal, honest estimates, inspection and adaptation. With an AI as Scrum Master, the ceremonies happen every session, velocity and estimation accuracy are measured, and every decision is recorded where a recruiter, a colleague or your future self can audit it.

## What Claude does with this skill

- **Designs before building:** a short discovery stage with personas, user stories, the state of the art and a data check, closed by your decision to go, adjust or shelve the idea.
- **Runs the sprint:** planning with planning poker (you vote first, to avoid anchoring), a daily at the start of each session, an end-of-day wrap-up that compares estimated vs. perceived points and projects the sprint, a review and a retrospective.
- **Leaves product decisions with you:** sprint goal, scope and priority come to you as options, with a recommendation.
- **Does the work, locally and on GitHub:** files, branches, commits, push, issues, milestones, PRs and comments (manager mode, the default). You review and say "merge". When it can't reach something, it falls back to giving you the commands, one per box, in your shell's syntax.
- **Writes issues and PRs to a standard:** Conventional Commits titles, acceptance criteria as checkboxes, PR bodies with evidence. It always gives you the PR text.
- **Reviews for quality:** clean code, tests, reproducible setup (`.venv` and pinned dependencies for Python), documentation backed by evidence, ADRs.
- **Improves the method:** at each retrospective it asks whether something should become a rule, one experiment at a time.

## Getting started

1. **Install the skill**
   - **Claude app:** upload the packaged skill (this folder zipped) in your skill settings.
   - **Claude Code:** copy this folder to `~/.claude/skills/solo-scrumban/` (all projects) or to `.claude/skills/solo-scrumban/` inside a repository.
2. **Start a project:** ask Claude to "start project X with the solo-scrumban method".
3. **Set it up:** in the first session, Claude asks for your project settings (your name, languages, OS and terminal, sprint length, guided or manager mode) and records them in the project's `docs/process.md`. From then on, every session follows them.
4. **Discover before you build:** Claude runs the discovery with you (2 to 3 working days by default), and Sprint 1 only starts after your "go".

## Layout

```
SKILL.md                    # core rules (what Claude reads first)
references/
  discovery.md              # script of the stage before Sprint 1
  ceremonies.md             # script for each event
  github.md                 # board, labels, branches, commits, PRs, commands
  quality.md                # clean code, tests, environment, docs, data practices, lessons
  evolution.md              # adopted practices, experiments, how the skill changes
assets/
  templates/en/             # issue, PR and milestone templates; discovery, process (with settings), retro and ADR docs
  templates/pt-BR/          # the same, in Brazilian Portuguese
  scripts/create-labels.sh  # extra labels via gh
CHANGELOG.md
```

## Origin

The method was built and tested in two real data projects by the author, before becoming a skill:

- [chuva-es](https://github.com/renanricardosilva/chuva-es) — rainfall data for Espírito Santo, Brazil (PostgreSQL/PostGIS, QGIS, Power BI): sprints 1 to 6, Nov–Dec 2026, with velocity history, retrospectives and ADRs in the repository.
- [ar-saude-es](https://github.com/renanricardosilva/ar-saude-es) — air quality and public health data pipeline (Python, GitHub Actions, pytest).

Their retrospectives are where the rules came from: the end-of-day calibration, the day-by-day plan, one command per box, "green is not success", and the other lessons listed in `references/quality.md`.

## Contributing

The skill evolves through its own method: open an issue with acceptance criteria, work on a branch, open a PR. Changes are recorded in the [CHANGELOG](CHANGELOG.md) (SemVer). See `references/evolution.md`.

## Author

**Renan Ricardo Silva** — [github.com/renanricardosilva](https://github.com/renanricardosilva)

## License

MIT.
