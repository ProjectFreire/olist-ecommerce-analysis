-- Faturamento total dos pedidos

SELECT 
    ROUND(SUM(price), 2) AS faturamento_produtos,
    ROUND(SUM(freight_value), 2) AS total_frete,
    ROUND(SUM(price + freight_value), 2) AS faturamento_total
FROM order_items;