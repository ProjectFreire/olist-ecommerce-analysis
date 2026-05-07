-- Verificar quantidade de registros em cada tabela

SELECT COUNT(*) AS total_customers
FROM customers;

SELECT COUNT(*) AS total_orders
FROM orders;

SELECT COUNT(*) AS total_order_items
FROM order_items;

SELECT COUNT(*) AS total_products
FROM products;

SELECT COUNT(*) AS total_payments
FROM payments;

SELECT COUNT(*) AS total_reviews
FROM reviews;

-- Verificar quantidade de registros em cada tabela

SELECT COUNT(*) AS total_customers
FROM customers;

SELECT COUNT(*) AS total_orders
FROM orders;


-- ===============================
-- NOVA QUERY (JOIN)
-- ===============================

SELECT 
    o.order_id,
    o.customer_id,
    c.customer_city,
    c.customer_state
FROM orders o
JOIN customers c 
    ON o.customer_id = c.customer_id
LIMIT 10;

-- Juntando pedidos com itens (faturamento)

SELECT 
    o.order_id,
    o.order_purchase_timestamp,
    oi.product_id,
    oi.price,
    oi.freight_value
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
LIMIT 10;

-- Faturamento por pedido

SELECT 
    order_id,
    ROUND(SUM(price + freight_value), 2) AS faturamento_pedido
FROM order_items
GROUP BY order_id
ORDER BY faturamento_pedido DESC
LIMIT 10;


-- =====================================
-- BASE FINAL CORRIGIDA PARA POWER BI
-- =====================================

SELECT 
    o.order_id,
    c.customer_state,
    
    oi.price,
    oi.freight_value,
    
    ROUND((oi.price + oi.freight_value), 2) AS total_valor,

    r.review_score,

    ROUND(
        JULIANDAY(o.order_delivered_customer_date) - 
        JULIANDAY(o.order_purchase_timestamp),
        2
    ) AS tempo_entrega_dias

FROM orders o

JOIN customers c 
    ON o.customer_id = c.customer_id

JOIN order_items oi 
    ON o.order_id = oi.order_id

LEFT JOIN reviews r 
    ON o.order_id = r.order_id

WHERE o.order_delivered_customer_date IS NOT NULL;

