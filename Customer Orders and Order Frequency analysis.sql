CREATE OR REPLACE VIEW customer_order_frequency AS
WITH order_diffs AS (
  SELECT 
    c.customerid, 
    c.firstname, 
    c.lastname,
    o.order_id,
    o.order_date,
    LAG(o.order_date) OVER (PARTITION BY c.customerid ORDER BY o.order_date) AS prev_order_date
  FROM customers c
  LEFT JOIN orders o ON c.customerid = o.customer_id
)
SELECT 
  customerid,
  firstname,
  lastname,
  COUNT(order_id) AS total_orders,
  MIN(order_date) AS first_order,
  MAX(order_date) AS last_order,
  AVG(EXTRACT(day FROM AGE(order_date, prev_order_date))) AS avg_days_between_orders
FROM order_diffs
GROUP BY customerid, firstname, lastname;
