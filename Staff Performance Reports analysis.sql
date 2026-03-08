CREATE OR REPLACE VIEW staff_performance AS
SELECT 
    st.staff_id, 
    st.first_name || ' ' || st.last_name AS staff_name,
    COUNT(o.order_id) AS orders_handled,
    SUM(oi.quantity * oi.list_price) AS sales_amount,
    AVG(oi.quantity * oi.list_price) AS avg_order_value
FROM staffs st
LEFT JOIN orders o ON st.staff_id = o.staff_id
LEFT JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY st.staff_id, staff_name;
