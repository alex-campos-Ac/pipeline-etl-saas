# Pipeline de ETL e Análise de Métricas de Negócio (SaaS) 🚀

## 📋 Sobre o Projeto
Este projeto simula o pipeline de dados de uma empresa de Software as a Service (SaaS).
O objetivo principal foi construir um processo de ETL (Extração, Tratamento e Carga) automatizado para integrar dados de fontes
distintas e transformá-los em inteligência de negócios através do cálculo das principais métricas de crescimento e retenção.

---

## 🛠️ Tecnologias Utilizadas
* **Python (Pandas):** Extração, limpeza e normalização dos dados brutos.
* **SQLite:** Modelagem do banco de dados relacional e execução de queries analíticas.
* **Google Colab:** Ambiente de desenvolvimento do pipeline.
* **Power BI:** Criação do dashboard executivo para visualização das métricas.

---

## 🏗️ Etapas do Pipeline (Ações Técnicas)

### 1. Extração e Tratamento (Python)
* Identificação e tratamento de valores nulos e duplicados nos dados brutos.
* Padronização de tipos de dados (conversão de strings para formatos de data e numéricos).
* Exportação dos dados limpos para tabelas estruturadas no banco relacional.

### 2. Modelagem de Dados & Ingestão (SQLite)
* Criação de um banco de dados relacional (`.db`).
* Estruturação e relacionamento entre as entidades: `usuarios` ➡️ `assinaturas` ➡️ `pagamentos`.

### 3. Análise Avançada (SQL)
* Desenvolvimento de queries utilizando **JOINs, Subqueries e Funções de Agregação** para extrair métricas vitais de saúde do negócio,
tais como:
  * **MRR (Receita Recorrente Mensal):** Previsibilidade financeira da plataforma.
  * **ARPU (Receita Média por Usuário):** Ticket médio gasto por cliente ativo.
  * **Churn (Taxa de Cancelamento):** Monitoramento de perda de assinantes.
  * **Retenção:** Análise do tempo de permanência do cliente na base.

### 4. Visualização de Dados (Power BI)
* Construção de um Dashboard focado em tomadores de decisão, permitindo o acompanhamento visual da evolução do faturamento e comportamento
dos planos assinados.

---

## 📂 Estrutura do Repositório
* `data/`: Amostras dos arquivos originais utilizados.
* `notebooks/`: Script Python (`.ipynb`) com o processo completo de ETL.
* `sql/`: Arquivos `.sql` com as queries analíticas de negócio desenvolvidas.
* `dashboard/`: Arquivo nativo do Power BI (`.pbix`) e relatório em PDF.

---

## 📊 Visualização do Projeto
*Insira aqui um print de boa qualidade do seu dashboard final ou das tabelas de métricas geradas no SQL para validação visual rápida
do recrutador.*