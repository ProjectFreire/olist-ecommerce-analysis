-- Avaliação média por estado

SELECT 
    c.customer_state,
    ROUND(AVG(r.review_score), 2) AS media_avaliacao
FROM orders o
JOIN customers c 
    ON o.customer_id = c.customer_id
JOIN reviews r 
    ON o.order_id = r.order_id
GROUP BY c.customer_state
ORDER BY media_avaliacao DESC;