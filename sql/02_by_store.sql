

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
),

store_analysis AS (
    SELECT
        p.period,
        s.store_code,
        s.store_name,
        s.city,
        s.store_type,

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
        ) AS cancellation_rate_pct

    FROM stores s
    CROSS JOIN periods p

    LEFT JOIN orders o
        ON s.store_code = o.store_code
        AND o.order_date BETWEEN p.start_date AND p.end_date

    GROUP BY
        p.period,
        s.store_code,
        s.store_name,
        s.city,
        s.store_type
)

SELECT
    *,
    CASE
        WHEN total_orders >= 20 THEN 'Reliable'
        ELSE 'Below minimum - not ranked'
    END AS reliability_status

FROM store_analysis

ORDER BY
    period,
    cancellation_rate_pct DESC;