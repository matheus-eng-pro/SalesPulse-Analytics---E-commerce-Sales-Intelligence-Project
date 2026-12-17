CODIGO CRIADO VISANDO O DESEMPENHO COMERCIAL
-- PROJETO: SalesPulse Analytics
-- ANALISE: Indicadores Comerciais Mensais
-- FERRAMENTA: SQLite

SELECT
    mes_origem AS mes,
    COUNT(DISTINCT id_do_pedido) AS pedidos,
    SUM(quantidade) AS itens_vendidos,
    ROUND(SUM(subtotal_do_produto), 2) AS faturamento,
    ROUND(
        SUM(subtotal_do_produto) * 1.0
        / COUNT(DISTINCT id_do_pedido), 2
    ) AS ticket_medio

FROM vendas

WHERE status_do_pedido = 'Concluído'

GROUP BY mes_origem

ORDER BY CASE mes_origem
    WHEN 'JANEIRO' THEN 1
    WHEN 'FEVEREIRO' THEN 2
    WHEN 'MARÇO' THEN 3
    WHEN 'ABRIL' THEN 4
    WHEN 'MAIO' THEN 5
    WHEN 'JUNHO' THEN 6
END;

