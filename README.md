# Pipeline de ETL e Análise de Métricas de Negócio (SaaS) 🚀

## 📋 Sobre o Projeto

Este projeto simula o pipeline de dados de uma empresa de Software as a Service (SaaS), com **histórico mensal de 12 meses**. O objetivo foi construir um processo de ETL (Extração, Tratamento e Carga) para integrar dados de usuários, assinaturas e pagamentos, e transformá-los em métricas de negócio calculadas **ao longo do tempo** — não em um único ponto fixo — permitindo análise real de crescimento, receita e retenção.

> **v2 (atual):** versão evoluída de uma primeira análise que usava apenas um snapshot fixo. Nesta versão, a base foi reconstruída com histórico de 12 meses, entradas e cancelamentos distribuídos ao longo do período, permitindo o cálculo real de métricas mensais de churn, MRR e LTV.

## 🛠️ Tecnologias Utilizadas

- **Python (Pandas):** geração, extração, limpeza e normalização dos dados brutos.
- **SQLite:** modelagem do banco de dados relacional e queries analíticas (CTEs, agregações temporais).
- **Google Colab:** ambiente de desenvolvimento do pipeline.
- **Power BI (DAX):** modelagem de dados, tabela calendário e medidas de negócio para o dashboard executivo.

## 🏗️ Etapas do Pipeline

### 1. Extração e Tratamento (Python)
- Geração de base sintética com 200 usuários e histórico de 12 meses de assinaturas e pagamentos.
- Identificação de valores nulos com significado de negócio (ex: `data_cancelamento` nula = cliente ainda ativo — não é dado faltante).
- Criação de coluna derivada `status` (`ativo` / `cancelado`) para facilitar segmentação.
- Exportação dos dados limpos para tabelas estruturadas no banco relacional.

### 2. Modelagem de Dados (SQLite)
- Banco relacional (`.db`) com as entidades: `usuarios` → `assinaturas` → `pagamentos`.

### 3. Análise Avançada (SQL)
Queries com `JOIN`, `GROUP BY`, `strftime` e **CTEs (Common Table Expressions)** para:
- **MRR mensal:** receita recorrente por mês.
- **Clientes ativos por mês:** contagem de assinaturas vigentes em cada período.
- **Churn Rate mensal (%):** cancelamentos do mês / clientes ativos no início do mês.

### 4. Modelagem e Visualização (Power BI / DAX)
- Tabela `Calendario` dedicada, com coluna de ordenação cronológica (`AnoMesNumero`).
- Tabela `Medidas` separada dos dados brutos, contendo as fórmulas DAX do modelo.
- Medidas: `MRR`, `Clientes Ativos`, `Cancelamentos`, `Churn Rate %`, `ARPU`, `LTV`, `MRR Novo`, `MRR Churn`.

## 📂 Estrutura do Repositório

- `data/`: amostras dos arquivos gerados (usuários, assinaturas, pagamentos).
- `notebooks/`: script Python (`.ipynb`) com o processo completo de ETL.
- `sql/`: queries analíticas de negócio (incluindo CTEs de churn mensal).
- `dashboard/`: arquivo `.pbix` e relatório em PDF/imagens.

## 🧠 Insights de Negócio

- **MRR** cresceu de forma consistente ao longo do período analisado, atingindo pico de aproximadamente R$ 15 mil/mês, refletindo aquisição contínua de novos clientes.
- **Churn Rate mensal** oscilou entre ~1% e ~9%, com pico identificado em janeiro e tendência de alta a partir de abril — um sinal de alerta que, em um cenário real, indicaria necessidade de investigação sobre retenção.
- **ARPU** (receita média por usuário ativo) ficou em torno de R$ 659,56.
- **LTV** (valor total estimado por cliente ao longo do relacionamento) ficou em R$ 729,23 — relativamente próximo do ARPU, o que reflete a taxa de churn elevada definida no cenário simulado.

## ⚠️ Nota Metodológica

Os dados usados são **sintéticos**, gerados via script Python com parâmetros de churn definidos deliberadamente altos (~30% de probabilidade de cancelamento por assinatura), para criar um cenário de risco que gerasse insights de negócio relevantes para discussão. Esse valor é bem acima do churn mensal típico de uma empresa SaaS real (normalmente entre 1% e 2% ao mês) — a escolha foi intencional para exercitar cálculo de métricas de retenção em um cenário de maior instabilidade.

## 📊 Próximos Passos

- Cohort analysis (retenção por safra de entrada).
- Segmentação de churn por plano.