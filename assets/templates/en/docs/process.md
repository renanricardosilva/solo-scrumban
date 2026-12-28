# Working process

How this project is run: Scrum adapted for one person, with a Kanban board in GitHub Projects (GitHub's Kanban template: Backlog → Ready → In progress → In review → Done) and GitHub as the central tool. It follows the [solo-scrumban](https://github.com/renanricardosilva/solo-scrumban) method, version X.Y.Z.

## Project settings

Read by the AI Scrum Master at the start of every session. Change them here, by PR.

- **Product Owner:** <name>
- **Conversation language:** <e.g., English>
- **Artifact language** (issues, PRs, commits, docs): <e.g., English>
- **Environment:** <OS> · <terminal, e.g., PowerShell, bash, zsh> · <editor>
- **Sprint:** <N> working days, <first day> to <last day>; day off: <day>; planning: <day>
- **Operating mode:** manager (Claude executes locally and on GitHub) / guided (the PO executes)
- **Python environment:** `.venv` (yes/no)
- **Field diary:** <comments on the sprint's closing issue (default) / another place>
- **Project handbook:** `docs/handbook/`, updated at every sprint closing, with a new line in its edition table
- **Other closing extras:** <e.g., portfolio in `<owner>/<repository>`> (or: none)

## Roles

- **Product Owner and developer:** <name>, who sets priorities, makes product decisions and does the work.
- **Scrum Master and technical review:** an AI assistant, which runs the events, reviews code, writing and decisions, and proposes alternatives.

## Sprints

- **Length:** six working days (Monday to Saturday), Sunday off.
- **Planning:** each sprint has a **goal**, a **commitment** and **stretch** items (label `stretch`), recorded in a GitHub milestone, with a day-by-day plan.
- **Daily scrum:** at the start of each session — what was done, what got in the way, what to do today.
- **End-of-day wrap-up:** at the end of each session — point calibration (estimated vs. perceived, commented on the issue), field diary (a short account of the day) and sprint projection.
- **Closing:** two separate events. The **review** looks at the product (what was delivered, against the goal, and what changes in the plan; `docs/reviews/`). The **retrospective** looks at the work (how it went and what changes in the method; `docs/retrospectives/`).

## Estimation: planning poker

- Points on the Fibonacci sequence (1, 2, 3, 5, 8, 13), in the board's **Estimate** field; issues above 8 are split.
- Points are **relative, not hours**.
- **Calibration:** at the end of each day, a short comment on each issue worked on ("estimated 5 · perceived 3 · PO: 40 min: why"). Points measure the effort of the pair (PO and AI); the PO's time is recorded apart.
- **Velocity:** sum of the points of the issues delivered in a sprint, checked at the retrospective.

## Issue flow

1. The issue is born with a Conventional Commits title, **verifiable acceptance criteria** as checkboxes and dependencies in *Relationships → Blocked by*.
2. When work starts, the card moves to **In progress** (limit: 1) and the work happens on its own branch.
3. Commits follow [Conventional Commits](https://www.conventionalcommits.org/).
4. The PR carries the issue title, describes what it delivers with evidence and closes the issue with `Closes #N`; the card moves to **In review**.
5. Continuous integration: tests run on every PR; `main` is protected.
6. **Squash and merge**, branch deletion and local `main` update.

## Definition of Done

An issue is only done when:

- every acceptance criterion has been checked and ticked;
- the code runs from scratch following the README, in a fresh `.venv`, with dependencies pinned in `requirements*.txt`;
- there is at least one test for the main rule of the deliverable;
- the work is merged into `main` through a reviewed PR, with green tests;
- the README and ADRs reflect what was done.

## Decisions

Architecture and method decisions are recorded as ADRs in `docs/decisions/`.

## Velocity history

| Sprint | Period | Planned | Delivered | Sessions | Pts/session |
|--------|--------|---------|-----------|----------|-------------|
| 1 | mm/dd to mm/dd/yyyy | X + Y (stretch) | X | N | X/N |
