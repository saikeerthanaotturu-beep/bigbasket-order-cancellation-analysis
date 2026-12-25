SELECT
    CASE
        WHEN o.order_date BETWEEN '2026-08-01' AND '2026-09-30'
            THEN 'Period 1 (Aug-Sep)'
        ELSE 'Period 2 (Oct-Nov)'
    END AS period,
    COALESCE(c.sign_up_channel, 'Unknown') AS sign_up_channel,
    COUNT(*) AS total_orders,
    SUM(CASE WHEN o.status = 'cancelled' THEN 1 ELSE 0 END) AS cancelled_orders,
    ROUND(
        100.0 * SUM(CASE WHEN o.status = 'cancelled' THEN 1 ELSE 0 END)
        / COUNT(*), 1
    ) AS cancellation_rate_pct
FROM orders o
LEFT JOIN customers c
    ON o.customer_id = c.customer_id
WHERE o.order_date BETWEEN '2026-08-01' AND '2026-11-30'
GROUP BY period, COALESCE(c.sign_up_channel, 'Unknown')
ORDER BY period, cancellation_rate_pct DESC;