
-- Tempo médio de entrega (em dias)

SELECT 
    ROUND(AVG(
        JULIANDAY(o.order_delivered_customer_date) - 
        JULIANDAY(o.order_purchase_timestamp)
    ), 2) AS tempo_medio_entrega
FROM orders o
WHERE o.order_delivered_customer_date IS NOT NULL;