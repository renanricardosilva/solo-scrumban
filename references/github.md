# GitHub: board, conventions and commands

## Contents

- [Command format](#command-format)
- [Kanban board (GitHub Projects)](#kanban-board-github-projects)
- [Milestones = sprints](#milestones--sprints)
- [Labels](#labels)
- [Issues](#issues)
- [Branches](#branches)
- [Commits](#commits)
- [Pull requests](#pull-requests)
- [After the merge](#after-the-merge)
- [Protecting main and CI](#protecting-main-and-ci)
- [Manager mode: gh commands](#manager-mode-gh-commands)
- [New project](#new-project)
- [Known git pitfalls](#known-git-pitfalls)

## Command format

Always like this, one command per box, never chained with `&&` or `;` (chaining fails in some shells and hides which step broke). Use the syntax of the terminal in the project settings:

Creates the issue branch from the updated `main`:

```
git switch -c feat/coletor-iqar
```

When a command has a variable part, Claude fills it in. If Claude doesn't know the value (e.g., the issue number), it asks first, or writes the most likely value and says so.

---

## Kanban board (GitHub Projects)

The board is **GitHub's own Kanban project template**, used as it comes, so a new user's board works with the skill from the first day. One Project per repository, named after it and linked to it.

**Columns (Status field):** `Backlog` → `Ready` → `In progress` → `In review` → `Done`.

- `Backlog`: not yet planned for a sprint.
- `Ready`: in the current sprint's commitment or stretch, ready to be picked up.
- `In progress`: being worked on. **WIP limit: 1** (2 if one is blocked).
- `In review`: PR open, waiting for CI and the acceptance-criteria check.
- `Done`: merged and issue closed.

**Fields:** `Status` and **`Estimate`** (number), both from the template. Planning poker points go in `Estimate`. The sprint is the issue's milestone.

### Setting it up (once per project)

1. **Create from the template:** your profile or organization → **Projects** → **New project** → **Kanban**.
2. **Name** it after the repository: `...` → **Settings** → project name. Set **visibility** there too (public if the repository is public and the board should be visible, e.g., in a portfolio; PO decision).
3. **WIP limit:** on the `In progress` column, `...` → **Set limit** → `1`.
4. **Link it to the repository:** in the repository, **Projects** tab (in a narrow window it hides under the `...` at the end of the tab bar) → **Link a project**. If there is no Projects tab, enable it in **Settings → General → Features → Projects**.
5. **Workflows** (`...` → **Workflows**): keep **Auto-add to project** on, with the filter `is:issue is:open` for the repository, so new issues land on the board; keep **Item closed** and **Pull request merged** setting `Done`.
6. **Repository setting:** **Settings → General → Pull Requests → Automatically delete head branches**, so merged branches go away on their own.

### Using it

- **Set an Estimate:** click the card's **title** to open the side panel; the `Estimate` field is on the right, next to Status. To set many at once, use a table view (the template's *Team items*) and edit the cells.
- **Move cards** by dragging or by changing `Status` in the side panel.
- **Column totals:** each column header shows the sum of `Estimate`, which is the sprint's remaining and delivered points at a glance.

**Views:**
- *Board* (the template's *Backlog* view), filtered by the current milestone during the sprint: `milestone:"Sprint N - <goal>"`.
- *Table* (the template's *Team items*) to edit estimates and order the backlog.
- *Velocity (points per sprint)*: **Insights** → new chart, bar, X axis = Milestone, Y axis = sum of `Estimate`, filter `is:closed`.

## Milestones = sprints

- Name: `Sprint N - <short goal>` (e.g., `Sprint 4 - Do banco ao painel`, `Sprint 6 - Mapas da chuva no ES`).
- Due date: the last day of the sprint (Saturday).
- Description: template `milestone.md` (goal, commitment, stretch, day-by-day plan).
- Every sprint has a **closing issue** (e.g., "docs: fechamento da Sprint 6") for the tested recipe, the retrospective and the velocity update. Close the milestone after that issue's PR is merged.

## Labels

Use GitHub's default labels for the kind of work, as in the existing repositories:

| Label | Use |
|---|---|
| `enhancement` | new deliverable (feat) |
| `documentation` | docs, ADRs, retrospectives, closing issues |
| `bug` | something that should work and doesn't |

Extra labels, created with `assets/scripts/create-labels.sh`:

| Label | Use |
|---|---|
| `stretch` | sprint stretch goal (outside the commitment) |
| `blocked` | waiting on something external |
| `spike` | time-boxed investigation |
| `adr` | creates or revises a recorded decision |
| `process` | change to the method (candidate for evolving the skill) |

Points live in the board's `Estimate` field, not in labels.

## Issues

The standard, as used in the reference project chuva-es (e.g., #42):

- **Title in Conventional Commits format**, the same as the future PR and squash commit: `feat: Power BI conectado ao banco, com o modelo de dados`, `feat: views SQL de chuva mensal e climatologia por região`, `docs: fechamento da Sprint 6`.
- **Body:** one sentence saying what the issue delivers, then **Critérios de aceite** as checkboxes. Criteria are concrete and verifiable (file paths, formats, what must not happen, e.g., "Nenhuma senha ou credencial no repositório"), and scope cuts are written into the criterion itself ("... fica para a história 1 (backlog)"). The last criterion is always **"Integrado ao `main` via PR revisado"**.
- **Sidebar:** assignee: the PO; type label (`enhancement`, `documentation`, `bug`); the project (Status, Estimate); the sprint milestone; dependencies in **Relationships → Blocked by / Is blocking** (GitHub's native issue dependencies, not text in the body).
- **On closing:** calibration comment `estimado X · percebido Y: motivo`.

Templates: `assets/templates/<lang>/github/ISSUE_TEMPLATE/` (`task.md`/`tarefa.md`, `bug.md`, `spike.md`). Copy them to the repository's `.github/ISSUE_TEMPLATE/` (the templates folder is named `github/`, without the dot, so the skill repository itself doesn't pick them up and remote tools can write it).

Example (pt-BR, from chuva-es #42):

```markdown
Conectar o Power BI Desktop ao banco `ambiental_es` e montar o modelo de dados que vai sustentar as páginas do painel.

**Critérios de aceite**

- [ ] Power BI Desktop instalado ou atualizado, com a versão registrada em `docs/ambiente.md`
- [ ] Conexão ao PostgreSQL (modo Importação), consumindo as views do #30 e as dimensões necessárias
- [ ] Projeto salvo em `powerbi/`, de preferência no formato Power BI Project (`.pbip`), que é texto e funciona bem com o Git
- [ ] Nenhuma senha ou credencial no repositório
- [ ] Instruções para abrir o projeto e atualizar os dados
- [ ] Integrado ao `main` via PR revisado
```

## Branches

`<type>/<short-kebab-case-description>`, with Conventional Commits types:

- `feat/coletor-iqar`
- `ci/dados-em-branch-propria`
- `docs/fechamento-sprint-6`
- `fix/fuso-horario-carga`

One branch per issue. Never work directly on `main`.

## Commits

[Conventional Commits](https://www.conventionalcommits.org/), in the repository language, short, with a scope when it helps:

```
feat(etl): carga da série histórica 2006–2018
fix(sql): converte horário para UTC antes de agregar
docs(adr): 0007 — mapas da chuva no QGIS
test(etl): testes do coletor do IQAr
ci: testes automáticos em push e PR
chore(data): coleta do IQAr 2026-12-13T14:29Z
refactor: notebook passa a usar o etl.inmet
```

Types: `feat`, `fix`, `docs`, `test`, `refactor`, `perf`, `ci`, `build`, `chore`, `style`. Small, frequent commits; squash keeps `main`'s history clean.

A commit, step by step (separate boxes):

```
git status
```

```
git add caminho/do/arquivo.py
```

```
git commit -m "feat(etl): carga das estações automáticas do ES"
```

```
git push -u origin feat/carga-estacoes
```

(After the first `push -u`, plain `git push` is enough.) Prefer `git add` with explicit paths over `git add .`, so nothing slips in by accident.

## Pull requests

The standard, as used in the reference project chuva-es (e.g., #94):

- **Title** = the issue title in Conventional Commits, which becomes the squash commit; GitHub appends `(#N)` on merge.
- **Body:** one sentence of summary, then a bullet list of what was delivered, **with evidence** (file paths, numbers, what was tested and when), then `Closes #N`. Lean: no long checklists; the acceptance criteria are ticked in the issue.
- **Sidebar:** same type label and milestone as the issue.

Example (pt-BR, from chuva-es #94):

```markdown
Fechamento da Sprint 6.

- Receita do README testada do zero em 12/12/2026, num banco descartável: igual ao banco principal em 12 conferências (3.578.640 medições, ...).
- `docs/processo.md`: velocidade da Sprint 6 (42 de 42, em 5 sessões).
- `docs/revisoes/sprint-06.md`: o que foi entregue, objetivo, teste da receita e impacto no plano.
- `docs/retrospectivas/sprint-06.md`: promessas, velocidade, o que funcionou, o que travou, o que aprendi e o que muda.

Closes #82
```

**Delivering the PR text:**
- The PO opens the PR → Claude gives two boxes: one with the title, one with the full Markdown body, ready to paste. If the body contains code blocks, the outer box uses four backticks instead of three so it doesn't break.
- Claude opens the PR (manager mode) → the body goes into the PR; in chat, only the link and a one-line summary.

Before asking for the merge, Claude checks: green CI, acceptance criteria ticked in the issue, docs updated, no unwanted files in the diff.

**Merge:** always **Squash and merge**, with the branch deleted. Merging is the PO's call (in manager mode, Claude merges only after "go ahead and merge").

## After the merge

Separate boxes, in this order:

```
git switch main
```

```
git pull
```

```
git branch -d feat/coletor-iqar
```

```
git fetch --prune
```

With squash, `git branch -d` may complain that the branch is "not fully merged" (the commits got new hashes). If the PR really was merged, use `git branch -D feat/coletor-iqar`. Claude explains this when it happens, not before.

## Protecting main and CI

- **"Proteção da main" ruleset:** PR required, `pytest` check required, no force push or deletion. Test it with a direct push that must be rejected.
- **CI:** a `Testes` workflow (pytest) on every push to `main` and every PR. Reference: ar-saude-es `.github/workflows/testes.yml`.
- **Before designing an automation that writes to the repository, check the rules it will hit** (ar-saude-es sprint 1: the bot couldn't write to the protected `main`; the fix was an orphan data branch).
- Data collected by bots lives in its own branch (e.g., `dados-iqar`); `main` holds only code.

## Manager mode: gh commands

Manager mode is the default. With an authenticated `gh`, Claude runs these itself and reports with links; they are listed here for reference and for guided mode. In sessions where GraphQL is unavailable, use the REST API (`gh api repos/<owner>/<repo>/...`).

Create an issue (body from a file, to keep the checkboxes):

```
gh issue create --title "feat: mapa da chuva média anual" --body-file issue.md --milestone "Sprint 6 - Mapas da chuva no ES" --label enhancement --assignee @me
```

Create a milestone:

```
gh api repos/<owner>/<repo>/milestones -f title="Sprint 7 - <goal>" -f due_on="2026-12-19T23:59:59Z" -F description=@milestone.md
```

Open a PR:

```
gh pr create --title "feat(qgis): mapa da rede de estações" --body-file pr.md --base main --label enhancement --milestone "Sprint 6 - Mapas da chuva no ES"
```

Calibration comment:

```
gh issue comment 78 --body "Fechamento 09/12: estimado 5 · percebido 8 — QGIS travado no layout."
```

Project fields (Status, Estimate), linking the project and issue dependencies need GraphQL (`gh project item-edit`, `gh project link`). If it is unavailable, Claude lists what the PO should set on the board, item by item.

## New project

Scrum Master's checklist. Items 1 and 2 come before Sprint 1; each of the others can be an issue of sprint 1, "Fundação":

1. Project settings agreed (`SKILL.md#project-settings`) and recorded in the process doc once the repository exists.
2. **Discovery** closed with the PO's "go" (`references/discovery.md`); its document is the first one committed to the repository.
3. Repository (public, if the PO wants it open), `README.md`, language `.gitignore`, license.
4. Copy from `assets/templates/<lang>/`: `github/ISSUE_TEMPLATE/*` → `.github/ISSUE_TEMPLATE/`, `github/pull_request_template.md` → `.github/`, the discovery and process docs (filled in), the ADR template as `0000` in the decisions folder, the review template in the reviews folder and the retrospective template in the retrospectives folder. pt-BR: `docs/concepcao.md`, `docs/processo.md`, `docs/decisoes/0000-modelo.md`, `docs/revisoes/_modelo.md`, `docs/retrospectivas/_modelo.md`. en: `docs/discovery.md`, `docs/process.md`, `docs/decisions/0000-template.md`, `docs/reviews/_template.md`, `docs/retrospectives/_template.md`.
5. Create the extra labels (`assets/scripts/create-labels.sh`).
6. Create the board from GitHub's Kanban template and set it up as in [Kanban board](#kanban-board-github-projects) (name, WIP limit, link, workflows, auto-delete branches).
7. README, from the discovery: question or problem, product vision, personas, user stories, stated limits, **roadmap in stages**, status, how to run, working method, author.
8. ADR 0001 with the first structural decision (data source, architecture).
9. Python environment: `.venv` created and ignored, `requirements.txt` and `requirements-dev.txt` with pinned versions, interpreter selected in the editor (`references/quality.md#python-environment`).
10. Test CI and `main` protection as soon as there is testable code.
11. Sprint 1 planned (milestone, issues with criteria, points, day-by-day plan).

## Known git pitfalls

Lessons from the retrospectives of the reference projects (chuva-es and ar-saude-es):

- `git status` before every commit and every branch switch.
- Check that the `.venv` is active (`(.venv)` in the prompt) before `pip install` or running code.
- **Close the notebook, QGIS and Power BI before** `git switch`, `git pull` or `git merge` (open files get rewritten on disk).
- Don't edit a branch after opening the PR without committing; fix a message before pushing with `git commit --amend`.
- Close unused editor tabs (an old tab saved over a new file in sprint 3).
- In README recipes, run **one command at a time**: pasting several at once let one error break the following steps unnoticed.
