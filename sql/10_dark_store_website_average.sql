WITH store_period_counts AS (
    SELECT
        CASE
            WHEN o.order_date BETWEEN '2026-08-01' AND '2026-09-30'
                THEN 'Period 1 (Aug-Sep)'
            ELSE 'Period 2 (Oct-Nov)'
        END AS period,

        s.store_code,
        s.store_name,

        COUNT(o.order_id) AS total_store_orders,

        SUM(
            CASE
                WHEN c.sign_up_channel = 'website' THEN 1
                ELSE 0
            END
        ) AS website_orders

    FROM orders o
    JOIN stores s
        ON o.store_code = s.store_code
    LEFT JOIN customers c
        ON o.customer_id = c.customer_id

    WHERE o.order_date BETWEEN '2026-08-01' AND '2026-11-30'
      AND s.store_type = 'Dark Store'

    GROUP BY
        period,
        s.store_code,
        s.store_name
),

reliable_stores AS (
    SELECT *
    FROM store_period_counts
    WHERE total_store_orders >= 20
)

SELECT
    period,
    COUNT(*) AS reliable_dark_stores,
    ROUND(AVG(website_orders), 2) AS average_website_orders_per_store
FROM reliable_stores
GROUP BY period
ORDER BY period;