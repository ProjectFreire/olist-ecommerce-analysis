-- Tempo de entrega x avaliação

SELECT 
    r.review_score,
    ROUND(AVG(
        JULIANDAY(o.order_delivered_customer_date) - 
        JULIANDAY(o.order_purchase_timestamp)
    ), 2) AS tempo_medio_entrega
FROM orders o
JOIN reviews r 
    ON o.order_id = r.order_id
WHERE o.order_delivered_customer_date IS NOT NULL
GROUP BY r.review_score
ORDER BY r.review_score;