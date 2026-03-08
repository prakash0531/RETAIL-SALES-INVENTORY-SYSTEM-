CREATE OR REPLACE VIEW store_sales_summary AS
SELECT 
    s.store_id, 
    s.store_name, 
    s.region,
    COUNT(o.order_id) AS total_orders,
    SUM(oi.quantity * oi.list_price) AS total_sales,
    SUM(oi.discount) AS total_discount
FROM stores s
JOIN orders o ON s.store_id = o.store_id
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY s.store_id, s.store_name, s.region;

