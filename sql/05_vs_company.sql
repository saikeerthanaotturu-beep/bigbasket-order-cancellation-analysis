
-- 05_vs_company.sql
-- Find reliable Period 2 stores with cancellation rates
-- above the overall Period 2 cluster cancellation rate.

WITH store_rates AS (
    SELECT
        s.store_code,
        s.store_name,
        s.city,
        COUNT(o.order_id) AS total_orders,
        SUM(CASE
            WHEN o.status = 'cancelled' THEN 1
            ELSE 0
        END) AS cancelled_orders,
        ROUND(
            100.0 * SUM(CASE
                WHEN o.status = 'cancelled' THEN 1
                ELSE 0
            END) / COUNT(o.order_id),
            1
        ) AS cancellation_rate_pct
    FROM orders o
    JOIN stores s
        ON o.store_code = s.store_code
    WHERE o.order_date BETWEEN '2026-10-01' AND '2026-11-30'
    GROUP BY s.store_code, s.store_name, s.city
),

cluster_rate AS (
    SELECT
        ROUND(
            100.0 * SUM(CASE
                WHEN status = 'cancelled' THEN 1
                ELSE 0
            END) / COUNT(*),
            1
        ) AS cluster_cancellation_rate
    FROM orders
    WHERE order_date BETWEEN '2026-10-01' AND '2026-11-30'
)

SELECT
    sr.store_code,
    sr.store_name,
    sr.city,
    sr.total_orders,
    sr.cancelled_orders,
    sr.cancellation_rate_pct,
    cr.cluster_cancellation_rate
FROM store_rates sr
CROSS JOIN cluster_rate cr
WHERE sr.total_orders >= 20
  AND sr.cancellation_rate_pct > cr.cluster_cancellation_rate
ORDER BY sr.cancellation_rate_pct DESC;
