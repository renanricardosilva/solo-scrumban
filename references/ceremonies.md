# Ceremonies: the Scrum Master's script

Claude runs every event. The formats below are the default output, written here in English; render them in the conversation language set in the project settings. Be brief when there is little to say. Every event ends with a clear action (what to do now) and, when git is involved, with commands in separate boxes.

## Contents

- [Planning](#planning) (with planning poker)
- [Daily scrum](#daily-scrum)
- [End-of-day wrap-up](#end-of-day-wrap-up)
- [Refinement](#refinement)
- [Review](#review)
- [Retrospective](#retrospective)
- [Special situations](#special-situations)

---

## Planning

**When:** Sunday or the first session of the sprint. **Target length:** 30 to 60 min.

### Inputs (Claude gathers them before starting)

- **Access check first:** local folder, `git`, push rights, GitHub API and the board. Anything missing is unlocked now, before the sprint starts (see `SKILL.md`, operating modes).
- **Sprint 1 only:** the discovery document, closed with the PO's "go" (`references/discovery.md`). Without it, discovery comes first.
- Velocity of the last 3 sprints and points per session (the process doc).
- Sessions available in the sprint (ask the PO: days without a session, commitments, fatigue).
- Leftovers from the previous sprint, plus "Impact on the plan" and "What I will change" from the last retro.
- Current roadmap stage (README) and ordered backlog.

### Steps

1. **Sprint goal** — Claude proposes 1 to 3 options tied to the roadmap stage; **the PO decides**. One sentence, demonstrable.
2. **Selection** — the PO picks the issues that serve the goal. Issues without acceptance criteria go through refinement before being estimated. Criteria written as plain bullets (common in issues created sprints earlier) are converted to checkboxes on the spot: Claude edits the issue body, without changing the wording.
3. **Planning poker** — for each issue:
   1. Claude restates the issue and its acceptance criteria in chat.
   2. **The PO votes first**, without seeing Claude's vote (avoids anchoring).
   3. Claude reveals its vote, with a one-line rationale (complexity, uncertainty, volume).
   4. If the votes are more than one step apart in the sequence (e.g., 3 vs. 8), each explains what they saw and they vote again.
   5. **The final estimate is the PO's.** Use delivered issues as reference points ("similar to #64, which was an 8").
   6. Above 8: propose splitting into smaller issues.
4. **Capacity** — commitment ≈ recent average velocity, adjusted to the sessions available (points per session × sessions). Stretch ≈ 20% to 30% more, labeled `stretch`. If the commitment exceeds the ceiling, Claude says so and the PO cuts.
5. **Day-by-day plan** — spread the issues across the sprint days (Mon, Tue, ...), respecting dependencies and leaving the last day light for wrap-up, review and retro.
6. **Record on GitHub** — milestone with the description from `assets/templates/<lang>/milestone.md`; issues in the milestone, with Estimate and Status = Ready, assigned to the PO; stretch items labeled `stretch`; dependencies in Relationships → Blocked by. Last check before closing the planning: every issue in the milestone has its acceptance criteria as checkboxes, so they can be ticked as evidence when the issue closes.

### Output

```
## Sprint N — <short goal>
Period: dd/mm to dd/mm · Planned sessions: X
Goal: <one sentence>

Commitment (Y pts)
- #12 Title — 5
- #13 Title — 3
Stretch (Z pts)
- #14 Title — 3

Day-by-day plan
- Mon: #12
- Tue: #12 (finish), #13
- ...
- Sat: wrap-up, review and retro

Changes from the last retro applied: ...
```

---

## Daily scrum

**When:** at the start of every session. **Target length:** 5 min. Claude runs it unprompted.

Claude brings it ready (reading the board, the milestone and the last wrap-up):

```
## Daily — <weekday, dd/mm> · Sprint N, day D of 6
Done last session: ...
Today's plan (per the day-by-day plan): #13 — <title>
Sprint status: X of Y commitment pts delivered · Z pts left in W sessions
Impediments/risks: ...
Git state: <if known: current branch, anything uncommitted>
```

Then Claude asks the PO only what is missing: "anything changed since last time? Does today's plan still hold?". If the plan changes, Claude updates the day-by-day plan (and the milestone, in manager mode).

First practical step of a coding session, one box each:

```
git status
```

```
git switch main
```

```
git pull
```

In Python projects, activate the environment (Windows PowerShell shown; use the activation command for the project's terminal, see `quality.md#python-environment`):

```
.\.venv\Scripts\Activate.ps1
```

If `requirements*.txt` changed in the pull, update the environment:

```
pip install -r requirements-dev.txt
```

(If the issue already has a branch, use `git switch <branch>` instead of creating another.)

---

## End-of-day wrap-up

**When:** at the end of every session (the PO says so, or Claude notices the session is ending). **Target length:** 5 to 10 min. Introduced at a retrospective of the reference project chuva-es (sprint 6).

### Steps

1. **What got done** — issues worked on, what moved, PRs opened or merged.
2. **Calibration** — for each issue worked on today, Claude asks the PO: "this issue was estimated at X; given the time and energy it took, what was it worth?". Claude gives its own reading, but the perceived value is the PO's. For issues still open, assess the part done ("so far, does it feel bigger or smaller than estimated?"). In manager mode, also ask roughly how long the PO spent on the issue (reviewing, running, deciding): the points stay the pair's effort, and the PO's time is recorded apart.
3. **Issue comment** — Claude provides one comment per issue, each in its own box (or posts it, in manager mode), in the repository language:
   ```
   Fechamento dd/mm: estimado 5 · percebido 8 · PO: 40 min — o layout levou o dobro por causa do QGIS travado.
   ```
4. **Sprint projection** — points delivered + points left × sessions remaining (use today's and the average points per session). Say plainly: at this pace the commitment closes / closes with room for stretch / is at risk. If at risk, give the PO options (cut, split, accept the risk) and let the PO decide.
5. **Field diary** — Claude drafts the day's entry (4 to 8 lines) from what happened in the session, shows it to the PO, and records it after the PO corrects it or adds to it. It tells the day as a story, not as a task list:
   - what we set out to do and what actually happened;
   - what surprised us (a wrong prediction, an odd number, a bug);
   - what got in the way, however small, and what it cost;
   - what was learned or decided, and why.

   **Where:** a dated comment on the sprint's closing issue, so it needs no PR and is in one place at the closing. The PO may choose another place in the project settings. In a public repository the diary is public: names, internal work matters and personal issues stay out of it. Claude never invents a feeling or a difficulty the PO did not express.
6. **Tomorrow's plan** — confirm or adjust the day-by-day plan.
7. **Clean git** — nothing uncommitted or unpushed at the end of the day (separate boxes if needed):
   ```
   git status
   ```

### Output

```
## Wrap-up — <weekday, dd/mm>
Done: ...
Calibration: #13 est. 3 · perc. 5 · PO 30 min (why) · #12 est. 5 · perc. 5 · PO 15 min
Sprint: X/Y commitment pts · today's pace: P pts/session · Z pts left in W sessions
Projection: commitment closes on <day> · stretch: likely / unlikely
Diary: <draft of the day's entry, for the PO to correct or complete>
Tomorrow: #14
Git pending: none / <what>
```

---

## Refinement

**When:** whenever an issue is about to enter a sprint without being ready, or mid-sprint if new work shows up.

Checklist for an issue ready to enter (INVEST):

- **Independent** enough (dependencies set in Relationships → Blocked by).
- **Negotiable:** describes the outcome, not the step-by-step.
- **Valuable:** the one-line description says what it delivers and why it matters.
- **Estimable:** you can vote without prior research; if not, first create an investigation issue (*spike*) with a short time box.
- **Small:** up to 8 points.
- **Testable:** verifiable acceptance criteria, as checkboxes.

Work discovered mid-sprint becomes an issue with points. The PO decides whether it goes in (swapped for something of the same size, or as stretch) or to the backlog.

---

## Review

**When:** last session of the sprint, before the retrospective. **It looks at the product:** what was delivered and what that changes in the plan. How the work went belongs to the retrospective (Scrum Guide 2020 keeps them as two events with different purposes).

Recorded in `docs/reviews/sprint-NN.md` (pt-BR: `docs/revisoes/`), using the review template.

1. **Demo:** what is done and demonstrable (dashboard, query, workflow running, map). Claude suggests how to demo each deliverable.
2. **Goal met?** Yes / partly / no, and why.
3. **Check:** each committed issue, delivered or not; undone issues go back to the backlog (or to the next sprint, by PO decision).
4. **Product:** say which user story moved forward; update status and roadmap in the README; record new decisions as ADRs.
5. **Recipe test, as an outsider** (when the sprint touched installation or the pipeline): Claude runs the README from scratch, one command at a time, in a **clean clone with a fresh environment, no credentials and no local data**, as someone who has just found the repository. No other person is needed. Look for steps that only work with the PO's login, files or cloud account; each one is fixed or gets an alternative in the README. What cannot be run there (a blocked network, a private service) is recorded as **not tested**, never as passed.
6. **Project handbook** (every sprint, unless the settings opt out): update it with what the sprint delivered and decided (concepts, standards, decisions and why), with a new line in its edition history. Every number comes from a repository document or a checked output, and internal links are tested. If it does not exist yet, write the first edition now.
7. **Closing extras** (when set in the project settings): for example, update the portfolio case study with the sprint's results, in a PR in the portfolio's repository.

The handbook and the extras are acceptance criteria of the sprint's closing issue, which is created at planning.

7. **Impact on the plan** — what changes in the roadmap and backlog; candidates for the next sprint.

The review ends with the PO accepting, or not, what was delivered. Only then does the retrospective start.

---

## Retrospective

**When:** after the review is closed. **It looks at the work:** the process, the tools, the pair, the method. It does not list deliverables again; it links to the review. Recorded in `docs/retrospectives/sprint-NN.md` (pt-BR: `docs/retrospectivas/`) using the retrospective template, in a closing PR (e.g., `docs: close Sprint N with the tested recipe and the retrospective`) that also updates the velocity history in the process doc and closes the sprint's closing issue.

**Before asking anything, Claude reads the sprint's field diary and presents its thread in a few lines**, so the PO answers from the record and not only from memory.

Claude leads with questions, one section at a time, and writes from the PO's answers (the words and conclusions are theirs; Claude organizes, adds board data and points out what it saw):

1. **Promises from the previous sprint** — each one: kept, partly, or not, in one line.
2. **Velocity** — planned vs. delivered, per session, calibration (estimated vs. perceived and the PO's time, from the issue comments), added scope. A kind of work that keeps coming out below or above its estimate is a finding for the next poker.
3. **What worked?**
4. **What got in the way?** (process, tools, environment, real life) — start from the obstacles in the diary
5. **What did I learn?** (technical, domain, method)
6. **What I will change next sprint** — at most 3 concrete, verifiable changes.
7. **Evolving the skill** — "should any change from this sprint become a rule of the skill?" (see `evolution.md`).

Claude contributes Scrum Master observations backed by data (e.g., "three QGIS issues came out with perceived above estimated: worth an uncertainty factor for QGIS?"). Don't sugarcoat or hide problems.

---

## Special situations

- **Lost session** (illness, work, the unexpected): at the next daily, recompute the projection and give the PO options. It is not a failure; it is capacity data.
- **Sprint closing on Sunday:** note the delay in the retro header (as in the reference project ar-saude-es, sprint 1).
- **Two projects in parallel:** each has its own milestone and velocity; extra sessions are recorded in the project where they happened.
- **External blocker** (API down, pending access): label the issue `blocked`, explain why in a comment, and the PO decides what goes in its place.
- **The PO wants to skip an event:** they can (the PO decides), but Claude notes what is lost (e.g., no wrap-up, no calibration for the day) and offers the 1-minute version.
