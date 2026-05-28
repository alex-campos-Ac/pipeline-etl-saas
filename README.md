# Pipeline de ETL e Análise de Métricas de Negócio (SaaS) 🚀

## 📋 Sobre o Projeto
Este projeto simula o pipeline de dados de uma empresa de Software as a Service (SaaS). O objetivo principal foi construir um processo de ETL (Extração, Tratamento e Carga) automatizado para integrar dados de fontes distintas e transformá-los em inteligência de negócios através do cálculo e da análise das principais métricas de crescimento e retenção.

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
* Desenvolvimento de queries utilizando **JOINs, Subqueries e Funções de Agregação** para extrair métricas vitais de saúde do negócio, tais como:
  * **MRR (Receita Recorrente Mensal):** Previsibilidade financeira da plataforma.
  * **ARPU (Receita Média por Usuário):** Ticket médio gasto por cliente ativo.
  * **Churn (Taxa de Cancelamento):** Monitoramento de perda de assinantes.
  * **Retenção:** Análise do tempo de permanência do cliente na base.

### 4. Visualização de Dados (Power BI)
* Construção de um Dashboard focado em tomadores de decisão, permitindo o acompanhamento visual da evolução do faturamento e comportamento dos planos assinados.

---

## 🧠 Insights de Negócio & Análise de Risco
Após a consolidação e cruzamento dos dados via SQL, foram identificados pontos críticos sobre a saúde financeira do modelo SaaS avaliado:

* **Retenção:** O negócio possui um risco crítico de estabilidade. Se a empresa não conseguir reter especificamente os clientes *Fernanda Alves* ou *Igor Martins*, a perda de apenas um deles derruba o faturamento em **32%**.
* **Recorrência:** A receita recorrente (MRR) está altamente centralizada e desequilibrada. O plano **Premium** sustenta o negócio sozinho com **R$ 796** de faturamento (64% do faturamento total de R$ 1.240), gerando total dependência desse pacote de maior ticket (R$ 199), embora as transações estejam distribuídas de forma equilibrada entre os planos (4 pagamentos no Premium, 3 no Basic e 3 no Pro).
* **Crescimento:** O crescimento está travado pela falta de volume financeiro nos planos de entrada. Os planos **Basic** e **Pro** possuem quase o mesmo número de usuários que o Premium, mas não escalam o faturamento por possuírem tickets muito baixos (R$ 49 e R$ 99).
* **Churn:** O impacto financeiro do Churn (cancelamento) neste cenário atual é devastador. A perda de um único cliente de ticket alto equivale, financeiramente, à perda de **4 clientes** do plano Basic simultaneamente.

---

## 📂 Estrutura do Repositório
* `data/`: Amostras dos arquivos originais utilizados.
* `notebooks/`: Script Python (`.ipynb`) com o processo completo de ETL.
* `sql/`: Arquivos `.sql` com as queries analíticas de negócio desenvolvidas.
* `dashboard/`: Arquivo nativo do Power BI (`.pbix`) e relatório em PDF.

---

## 📊 Visualização do Projeto

### Análise de Métricas por Usuário e Plano (SQL)

![alt text](image-1.png)

![alt text](image.png)

### Dashboard Executivo (Power BI)
*Insira aqui um print de boa qualidade do seu dashboard final para validação visual rápida do recrutador.*