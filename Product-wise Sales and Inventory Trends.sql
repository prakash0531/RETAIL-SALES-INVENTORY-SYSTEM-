CREATE OR REPLACE VIEW product_sales_inventory AS
SELECT 
    p.product_id,
    p.product_name,
    b.brand_name,
    COALESCE(SUM(oi.quantity), 0) AS total_quantity_sold,
    COALESCE(SUM(oi.quantity * oi.list_price), 0) AS total_revenue,
    COALESCE(st.quantity, 0) AS quantity_in_stock
FROM products p
JOIN brands b ON p.brand_id = b.brand_id
LEFT JOIN order_items oi ON p.product_id = oi.product_id
LEFT JOIN stocks st ON p.product_id = st.product_id
GROUP BY p.product_id, p.product_name, b.brand_name, st.quantity;
