-- Ticket médio (valor médio por pedido)

SELECT 
    ROUND(AVG(faturamento_pedido), 2) AS ticket_medio
FROM (
    SELECT 
        order_id,
        SUM(price + freight_value) AS faturamento_pedido
    FROM order_items
    GROUP BY order_id
);