# Discovery: before Sprint 1

A project starts by understanding who it is for and what already exists, not by choosing tools. Discovery is a short stage that turns an idea into a designed project, or shows early that the idea is not ready.

Claude runs it; the PO decides. As in every event, Claude brings options and a recommendation, one step at a time, in the conversation language. The project settings are agreed first (`SKILL.md`, "Project settings"); environment details can wait for the "go".

## Contents

- [When it applies](#when-it-applies)
- [Time box](#time-box)
- [Steps](#steps)
- [Closing: the PO's decision](#closing-the-pos-decision)
- [Output](#output)
- [Pitfalls](#pitfalls)

---

## When it applies

- **New project:** always, before Sprint 1. An idea in the PO's stand-by list only becomes a project through discovery.
- **Project that changes its audience, merges with another or grows into something broader:** run it again for the new scope, reusing what still holds.
- **Project already under way without it:** the work does not stop. Claude offers a light version (personas, stories and limits, one session) at the next planning; the PO decides.
- **Study exercise or one-off script:** skip it, and say so.

## Time box

**2 to 3 working days** by default (the PO sets it). It runs as **Sprint 0**: once the repository exists, it has a milestone like any sprint, but its points stay out of the velocity, because it measures a different kind of work.

When the time box ends, the stage closes with what is known. Open questions become *spikes* or stated assumptions, not a reason to extend it: planning must not turn into postponing.

## Steps

### 1. Problem

One paragraph: what is badly solved today, for whom, and what happens if nobody solves it. No technology in the text. If the problem only makes sense with a tool in the sentence ("use X to..."), it is a learning goal: legitimate, but recorded as such.

### 2. Personas

**2 to 4 personas**, each one a concrete person with a decision to make, not a demographic profile:

| Persona | Decision or task | How they do it today | What gets in the way | Status |
|---|---|---|---|---|
| <name and role> | <what they need to decide or do> | <current way> | <pain> | assumption / confirmed |

- Every persona starts as an **assumption**. It becomes **confirmed** only after a conversation with a real person in that role, with the date recorded.
- **At least one short conversation** (15 to 30 min) happens during discovery. Claude prepares 5 open questions about what the person does today, not about whether they like the idea. If nobody is available in time, the conversation becomes an issue of Sprint 1.
- Mark the **primary persona**: when two needs compete, that one wins.
- No personal data in a public repository: use a role or a fictional name, never the real person's name or contact.

### 3. User stories

*"As a <persona>, I want <what>, so that <why>"*, with verifiable acceptance criteria as checkboxes. **3 to 6 stories** are enough to start, ordered by value to the primary persona. A story that fits no persona is cut, or reveals a missing persona.

### 4. State of the art

Two questions, answered with sources and access dates:

- **On the subject:** what already exists (products, dashboards, papers, open repositories)? What does each one do well, and what does it leave unanswered for our personas?
- **On the craft:** how are good projects of this kind built today (architecture, layout, tests, documentation)? What is worth adopting, and what is excess for one person?

Claude does the research and brings a short comparison (3 to 6 references). The result is a sentence saying **what this project does that the others do not**. "Something like it already exists" is a valid finding: contribute to it, use it, or narrow the scope.

### 5. Data feasibility

Test before promising. For each essential source: real access (download or request made, with the date), format, coverage, update frequency, license and known gaps. Mark *(tested)* or *(according to...)*. A source that could not be tested is a risk, with an alternative.

(Projects without data: apply the same test to the riskiest technical dependency.)

### 6. Stated limits

What the project **will not claim or do**, and why: out of scope, what the data does not support, who should not rely on it for what.

### 7. Design

- **Architecture in one sentence** plus a simple diagram; the first structural decision becomes ADR 0001.
- **Roadmap in stages**, each with something demonstrable at the end.
- **Smallest useful delivery (MVP):** the first thing the primary persona could use, and the story it serves.
- **Validation with real users** in the first stage that delivers something usable, not only in the last one.
- **Success criterion:** how we will know, in a few weeks, that the project was worth it.

## Closing: the PO's decision

Claude sums up the findings, the main risk and its recommendation. **The PO decides:**

- **Go:** the repository is set up (if it isn't yet) and Sprint 1 is planned.
- **Adjust:** change scope, persona or source, with one extra time box of 1 day at most.
- **Back to stand-by:** the idea returns to the list with the reason and what would make it worth resuming. This is a good result of discovery, not a failure.

## Output

The discovery document, from `assets/templates/<lang>/docs/` (`discovery.md` / `concepcao.md`), saved in the project's `docs/`. While there is no repository, it lives in the conversation, and it is the first document committed after a "go".

The README then carries the short version: problem, personas, stories, limits and roadmap. The discovery document is a record of the starting point; what changes later is recorded in ADRs and in the README.

```
## Discovery — <project>
Problem: <one sentence>
Primary persona: <who> — <decision> (assumption/confirmed)
Stories: <N>, the first one being ...
What already exists: <N references>; ours differs because ...
Data: <N of M sources tested>; main gap: ...
Smallest useful delivery: ...
Main risk: ...
Recommendation: go / adjust / stand-by, because ...
→ PO decision
```

## Pitfalls

- **Personas made up to justify the solution:** if every persona wants exactly what was already going to be built, be suspicious.
- **Tools chosen first:** the stack appears in step 7, not in step 1.
- **Everyone as the audience:** "society" is not a persona; a journalist who has to publish today is.
- **Endless discovery:** the time box is the safeguard.
- **Discovery filed and forgotten:** at every sprint review, check which story moved forward.
