CREATE OR REPLACE VIEW revenue_discount_summary AS
SELECT 
    o.order_id, 
    o.order_date,
    SUM(oi.quantity * oi.list_price) AS total_revenue,
    SUM(oi.discount) AS total_discount,
    (SUM(oi.quantity * oi.list_price) - SUM(oi.discount)) AS net_revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY o.order_id, o.order_date;
