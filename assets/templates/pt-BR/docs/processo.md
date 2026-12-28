# Processo de trabalho

Como o projeto é conduzido: Scrum adaptado para uma pessoa, com quadro Kanban no GitHub Projects (modelo Kanban do GitHub: Backlog → Ready → In progress → In review → Done) e o GitHub como ferramenta central. Segue o método [solo-scrumban](https://github.com/renanricardosilva/solo-scrumban), versão X.Y.Z.

## Configuração do projeto

Lida pelo Scrum Master (IA) no início de cada sessão. Para mudar, altere aqui, por PR.

- **Product Owner:** <nome>
- **Língua da conversa:** <ex.: português do Brasil>
- **Língua dos artefatos** (issues, PRs, commits, docs): <ex.: português do Brasil>
- **Ambiente:** <sistema operacional> · <terminal, ex.: PowerShell, bash> · <editor>
- **Sprint:** <N> dias de trabalho, de <primeiro dia> a <último dia>; folga: <dia>; planejamento: <dia>
- **Modo de operação:** gestor (a IA executa no repositório local e no GitHub) / guiado (o PO executa)
- **Ambiente Python:** `.venv` (sim/não)
- **Diário de campo:** <comentários na issue de fechamento da sprint (padrão) / outro lugar>
- **Apostila do projeto:** `docs/apostila/`, atualizada no fechamento de cada sprint, com uma linha na tabela de edições
- **Outros extras do fechamento:** <ex.: portfólio em `<dono>/<repositório>`> (ou: nenhum)

## Papéis

- **Product Owner e desenvolvedor:** <nome>, que define as prioridades, toma as decisões de produto e executa o trabalho.
- **Scrum Master e revisão técnica:** apoio de um assistente de IA, que conduz os eventos, revisa código, textos e decisões, e propõe alternativas.

## Sprints

- **Duração:** seis dias de trabalho (segunda a sábado), com folga no domingo.
- **Planejamento:** cada sprint tem um **objetivo**, um **compromisso** e um **desafio** (label `stretch`), registrados numa milestone do GitHub, com um plano por dia.
- **Daily:** no início de cada sessão — o que foi feito, o que travou e o que fazer hoje.
- **Fechamento do dia:** no fim de cada sessão — calibração dos pontos (estimado × percebido, comentado na issue), diário de campo (um relato curto do dia) e projeção da sprint.
- **Encerramento:** dois eventos separados. A **revisão** trata do produto (o que foi entregue, comparado ao objetivo, e o que muda no plano; `docs/revisoes/`). A **retrospectiva** trata do trabalho (como foi e o que muda no método; `docs/retrospectivas/`).

## Estimativa: planning poker

- Pontos na sequência de Fibonacci (1, 2, 3, 5, 8, 13), no campo **Estimate** do quadro; issues acima de 8 são quebradas.
- Os pontos são **relativos, não horas**.
- **Calibração:** ao fim de cada dia, um comentário curto em cada issue trabalhada ("estimado 5 · percebido 3 · PO: 40 min: motivo"). Os pontos medem o esforço da dupla (PO e IA); o tempo do PO fica registrado à parte.
- **Velocidade:** soma dos pontos das issues entregues numa sprint, conferida na retrospectiva.

## Fluxo de uma issue

1. A issue nasce com título em Conventional Commits, **critérios de aceite verificáveis** em caixinhas e dependências em *Relationships → Blocked by*.
2. Ao começar, o cartão vai para **In progress** (limite: 1) e o trabalho acontece numa branch própria.
3. Commits em [Conventional Commits](https://www.conventionalcommits.org/pt-br/).
4. O PR leva o título da issue, descreve o que entrega com evidências e fecha a issue com `Closes #N`; o cartão vai para **In review**.
5. Integração contínua: os testes rodam em cada PR; a `main` é protegida.
6. **Squash and merge**, exclusão da branch e atualização da `main` local.

## Definição de pronto

Uma issue só está pronta quando:

- todos os critérios de aceite foram verificados e marcados;
- o código roda do zero seguindo o README, num `.venv` novo, com as dependências fixadas nos `requirements*.txt`;
- há pelo menos um teste para a regra principal da entrega;
- o trabalho está integrado à `main` por um PR revisado, com os testes verdes;
- o README e os ADRs refletem o que foi feito.

## Decisões

Decisões de arquitetura e de método são registradas como ADRs em `docs/decisoes/`.

## Histórico de velocidade

| Sprint | Período | Planejado | Entregue | Sessões | Pts/sessão |
|--------|---------|-----------|----------|---------|------------|
| 1 | dd a dd/mm/aaaa | X + Y (desafio) | X | N | X/N |
