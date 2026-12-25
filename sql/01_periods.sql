
WITH period_data AS (
    SELECT
        CASE
            WHEN order_date BETWEEN '2026-08-01' AND '2026-09-30'
                THEN 'Period 1 (Aug-Sep)'
            WHEN order_date BETWEEN '2026-10-01' AND '2026-11-30'
                THEN 'Period 2 (Oct-Nov)'
        END AS period,

        order_id,
        order_value,
        status

    FROM orders
    WHERE order_date BETWEEN '2026-08-01' AND '2026-11-30'
)

SELECT
    period,
    COUNT(*) AS total_orders,

    SUM(CASE
        WHEN status = 'cancelled' THEN 1
        ELSE 0
    END) AS cancelled_orders,

    SUM(CASE
        WHEN status = 'delivered' THEN 1
        ELSE 0
    END) AS delivered_orders,

    ROUND(
        100.0 * SUM(CASE
            WHEN status = 'cancelled' THEN 1
            ELSE 0
        END) / COUNT(*),
        1
    ) AS cancellation_rate_pct,

    SUM(CASE
        WHEN status = 'cancelled' THEN order_value
        ELSE 0
    END) AS value_lost,

    SUM(CASE
        WHEN status = 'delivered' THEN order_value
        ELSE 0
    END) AS delivered_revenue

FROM period_data
WHERE period IS NOT NULL
GROUP BY period
ORDER BY period;
