WITH ranked AS (
    SELECT
        order_value,
        ROW_NUMBER() OVER (ORDER BY order_value) AS rn,
        COUNT(*) OVER () AS total_rows
    FROM orders
),
median_value AS (
    SELECT AVG(order_value) AS median_order_value
    FROM ranked
    WHERE rn IN (
        (total_rows + 1) / 2,
        (total_rows + 2) / 2
    )
)
SELECT
    ROUND(AVG(order_value), 2) AS mean_order_value,
    (SELECT median_order_value FROM median_value) AS median_order_value
FROM orders;