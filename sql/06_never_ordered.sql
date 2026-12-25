-- 05_never_ordered_customers.sql
-- Find customers who have never placed an order.

SELECT
    c.sign_up_channel,
    COUNT(c.customer_id) AS customers_never_ordered

FROM customers c

LEFT JOIN orders o
    ON c.customer_id = o.customer_id

WHERE o.order_id IS NULL

GROUP BY
    c.sign_up_channel

ORDER BY
    customers_never_ordered DESC;