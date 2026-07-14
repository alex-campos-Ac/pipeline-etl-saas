* Receita total
SELECT
SUM (p.valor) AS faturamento

FROm usuarios u
JOIN assinaturas a 
ON a.usuario_id = u.usuario_id


JOIN pagamentos p 
ON p.assinatura_id = a.assinatura_id


* Receita por plano
SELECT
a.plano,
SUM (p.valor) AS Faturamento

FROM 
usuarios u

JOIN assinaturas a
ON a.usuario_id = u.usuario_id

JOIN pagamentos p
ON p.assinatura_id = a.assinatura_id

GROUP BY a.plano



* Receita por usuário
SELECT
u.nome AS usuario,
SUM(p.valor_pago) AS receita_usuario

FROM usuarios u

JOIN assinaturas a
ON a.id_usuario = u.id_usuario

JOIN pagamentos p
ON p.id_assinatura = a.id_assinatura

GROUP BY u.nome


*Quantidade de usuários:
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


* ARPU
SELECT 
    ROUND(AVG(receita_usuario), 2) AS arpu
FROM (
    SELECT 
        u.nome AS usuario,
        SUM(p.valor_pago) AS receita_usuario
    FROM usuarios u
    JOIN assinaturas a ON a.id_usuario = u.id_usuario
    JOIN pagamentos p ON p.id_assinatura = a.id_assinatura
    GROUP BY u.nome
) AS receita_por_usuario


* MRR por mês
SELECT
    strftime('%Y-%m', data_cancelamento) AS mes,
    COUNT(*) AS cancelamentos
FROM assinaturas
WHERE status = 'Inativo'
GROUP BY mes
ORDER BY mes;


#churn rate (mês) = cancelamentos no mês / clientes ativos no início do mês