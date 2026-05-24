* Receita total
SELECT
SUM (valor_pago) faturamento

FROM usuarios u
JOIN assinaturas a
ON a.id_usuario = u.id_usuario

JOIN pagamentos p
ON p.id_assinatura = a.id_assinatura


* Receita por plano
SELECT
u.plano AS plano,
SUM (valor_pago) faturamento

FROM usuarios u
JOIN assinaturas a
ON a.id_usuario = u.id_usuario

JOIN pagamentos p
ON p.id_assinatura = a.id_assinatura

GROUP BY u.plano



Receita por usuário
🔴 PARTE 2 — NEGÓCIO SAAS
Quantidade de usuários:
ativos
cancelados

SELECT
count(a.status) status,
a.status AS assinaturas

FROM usuarios u
JOIN assinaturas a
ON a.id_usuario = u.id_usuario

JOIN pagamentos p
ON p.id_assinatura = a.id_assinatura

GROUP BY  status



Qual plano gera mais receita?
Ticket médio por plano
SELECT
u.plano AS plano,
count(p.id_pagamento)numero_pagamentos,
sum(p.valor_pago) faturamento,
sum(p.valor_pago) / count(p.id_pagamento) AS  tivket


FROM usuarios u
JOIN assinaturas a
ON a.id_usuario = u.id_usuario

JOIN pagamentos p
ON p.id_assinatura = a.id_assinatura

GROUP BY u.plano


ARPU
👉 (receita média por usuário)
SELECT
AVG(receita_usuario) AS arpu
FROM (

    SELECT
    u.nome AS usuario,
    SUM(p.valor_pago) AS receita_usuario

    FROM usuarios u

    JOIN assinaturas a
    ON a.id_usuario = u.id_usuario

    JOIN pagamentos p
    ON p.id_assinatura = a.id_assinatura

    GROUP BY u.nome

) AS receita_por_usuario 




🔴 PARTE 3 — ANÁLISE
Existe concentração de receita em poucos usuários?
Existe plano com poucos usuários mas alta receita?
Qual risco o negócio possui atualmente?



🔥 PARTE 4 — INSIGHTS (NÍVEL PORTFÓLIO)

Quero:

dado
interpretação
ação
⚠️ DIFERENCIAL DESSE PROJETO

Agora você precisa começar a pensar como SaaS de verdade:

👉 retenção
👉 recorrência
👉 crescimento
👉 churn