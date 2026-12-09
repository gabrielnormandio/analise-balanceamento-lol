# Análise de Balanceamento e Fatores de Vitória — League of Legends

Projeto de análise de dados utilizando **SQL** e **Python** para investigar o equilíbrio competitivo dos campeões em partidas ranqueadas de League of Legends, identificando candidatos a ajustes de balanceamento (*nerfs*) e diferenciando poder estatístico real de frustração da comunidade.

---

## 1. Problema de Negócio e Premissas
Em jogos competitivos, manter o equilíbrio entre personagens é essencial para a retenção e satisfação dos jogadores. O objetivo desta análise é responder:
* **Quais campeões apresentam poder excessivo** nas filas ranqueadas e exigem prioridade de ajuste?
* **Os campeões mais banidos são realmente os mais fortes**, ou os banimentos são motivados por frustração de mecânica de jogo?

**Premissas definidas para a análise:**
* **Relevância Estatística:** Considerados apenas campeões com volume mínimo de **1.000 partidas** registradas.
* **Corte de Poder Elevado:** Taxa de vitória (*Win Rate*) $\ge$ **53%**.
* **Corte de Banimento Alto:** Taxa de banimento (*Ban Rate*) $\ge$ **20%** do total de partidas.

---

## 2. Fonte e Arquitetura dos Dados
Os dados brutos foram obtidos no Kaggle ([League of Legends Ranked Matches](https://www.kaggle.com/datasets/paololol/league-of-legends-ranked-matches)) e estruturados em um banco relacional **SQLite** contendo 7 tabelas (`champs`, `matches`, `participants`, `teamstats`, `teambans`, `stats1` e `stats2`).

```text
analise-balanceamento-lol/
├── data/               # Dados brutos (.csv) e banco SQLite (.db) [ignorados no Git]
├── scripts/            # Script Python (Pandas/SQLite3) para ingestão e criação do banco
├── sql/                # Queries analíticas utilizando CTEs, UNION ALL e JOINs
└── outputs/            # Tabelas finais exportadas com os resultados