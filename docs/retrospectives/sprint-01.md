# Retrospective — Sprint 1: Ready for anyone to use

- **Period:** 12/14/2026 (one session; milestone due 12/19)
- **Goal:** the skill is ready for anyone to use: generic roles, per-project settings, manager mode by default, and scripts that run on Windows
- **Result:** goal met; commitment delivered (6 points) plus one issue added mid-sprint by the PO (#5, 3 points)

## Review: what was delivered

- **Generic skill** (#1, PR #3): the user is the Product Owner; per-project settings asked in the first session and recorded in the process doc; manager mode by default, with guardrails and an access check; commands adapted to the user's terminal; README for any user, with chuva-es and ar-saude-es as the method's origin. v2.0.0.
- **LF line endings in shell scripts** (#2, PR #4): `.gitattributes` with `*.sh text eol=lf`; verified in the local clone (`w/lf`). v2.0.1.
- **Board conventions from GitHub's Kanban template** (#5, PR #6): Ready, In review and the Estimate field; setup and usage guide for the board. v2.1.0.
- **Before the sprint:** repository created and connected (initial commit v1.2.0), repository renamed to English (`solo-scrumban`), Claude's GitHub access set up, board created from the template, automatic deletion of merged branches enabled.

## Velocity

- **Planned:** 6 points (#1 = 5, #2 = 1).
- **Added:** #5 = 3 points, by PO decision, as an issue with points.
- **Delivered:** 9 points in 1 session.
- **Calibration:** estimates matched the work done (#1 estimated 5, #2 estimated 1, #5 estimated 3: all as estimated).
- **Planning poker:** the PO's first votes were 2 (#1) and 3 (#2); after the discussion, the PO kept 5 and 1. The first vote for #2 reflected perceived risk ("Windows") rather than size.

## What worked

- **The method as a whole:** issues with acceptance criteria, poker, branch, PR and squash worked well, now with Claude executing.
- **Manager mode:** three PRs reviewed and merged in about an hour; the local folder synced by Claude.
- **Real examples:** screenshots of a real issue and PR aligned the templates with the standard in use.
- **Automatic deletion of merged branches:** better than deleting by hand.

## What got in the way

- **Access setup in the middle of the work:** linking the GitHub account and installing the Claude GitHub App took two extra steps.
- **Environment limits:** no Projects API (board fields set by hand), no branch deletion through the API, no remote writes to `.github` folders (templates moved to `github/`).
- **Naming after the first commit:** the repository name was decided after the initial commit (fixed with `--amend` before the first push).
- **Work before planning:** the Scrum Master prepared the work for #1 before the issue existed and was estimated.

## What I learned

- Linking a GitHub account vs. installing the GitHub App; `.gitattributes` and line endings; GitHub's Kanban project template (Estimate, WIP limits, workflows).

## Impact on the plan

- Next: test the skill in a real project sprint (installed in Claude Code), and package a release with the `.skill` file.

## What I will change next sprint

- **Synthesize and test the changes:** use the current version of the skill in a real sprint before adding new rules.

## Evolving the method

- **New rule (v2.2.0):** the access check happens before sprint planning, not in the middle of the sprint.
- **Confirmed:** automatic deletion of merged branches is part of the board setup.
