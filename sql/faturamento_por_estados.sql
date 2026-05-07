-- Faturamento por estado

SELECT 
    c.customer_state,
    ROUND(SUM(oi.price + oi.freight_value), 2) AS faturamento
FROM orders o
JOIN customers c 
    ON o.customer_id = c.customer_id
JOIN order_items oi 
    ON o.order_id = oi.order_id
GROUP BY c.customer_state
ORDER BY faturamento DESC;