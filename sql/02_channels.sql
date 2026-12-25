SELECT
    COALESCE(c.sign_up_channel, 'Unknown') AS sign_up_channel,
    COUNT(*) AS total_orders,
    SUM(CASE WHEN o.status = 'cancelled' THEN 1 ELSE 0 END) AS cancelled_orders,
    SUM(CASE WHEN o.status = 'delivered' THEN 1 ELSE 0 END) AS delivered_orders,
    ROUND(
        100.0 * SUM(CASE WHEN o.status = 'cancelled' THEN 1 ELSE 0 END) / COUNT(*),
        1
    ) AS cancellation_rate_pct
FROM orders o
LEFT JOIN customers c
    ON o.customer_id = c.customer_id
WHERE o.order_date BETWEEN '2026-10-01' AND '2026-11-30'
GROUP BY COALESCE(c.sign_up_channel, 'Unknown')
ORDER BY cancellation_rate_pct DESC;