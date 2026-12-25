-- 04_store_type_channel.sql
-- Analyse cancellations by store type, customer channel and period.

WITH periods AS (
    SELECT
        'Period 1 (Aug-Sep)' AS period,
        '2026-08-01' AS start_date,
        '2026-09-30' AS end_date

    UNION ALL

    SELECT
        'Period 2 (Oct-Nov)',
        '2026-10-01',
        '2026-11-30'
)

SELECT
    p.period,
    s.store_type,
    COALESCE(c.sign_up_channel, 'Unknown') AS sign_up_channel,

    COUNT(o.order_id) AS total_orders,

    SUM(
        CASE
            WHEN o.status = 'cancelled' THEN 1
            ELSE 0
        END
    ) AS cancelled_orders,

    ROUND(
        100.0 * SUM(
            CASE
                WHEN o.status = 'cancelled' THEN 1
                ELSE 0
            END
        ) / NULLIF(COUNT(o.order_id), 0),
        1
    ) AS cancellation_rate_pct,

    SUM(
        CASE
            WHEN o.status = 'cancelled' THEN o.order_value
            ELSE 0
        END
    ) AS cancelled_order_value

FROM orders o

JOIN stores s
    ON o.store_code = s.store_code

LEFT JOIN customers c
    ON o.customer_id = c.customer_id

JOIN periods p
    ON o.order_date BETWEEN p.start_date AND p.end_date

GROUP BY
    p.period,
    s.store_type,
    COALESCE(c.sign_up_channel, 'Unknown')

ORDER BY
    p.period,
    s.store_type,
    sign_up_channel;