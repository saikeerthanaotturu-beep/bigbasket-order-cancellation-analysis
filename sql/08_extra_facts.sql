
WITH period_orders AS (
    SELECT
        o.*,
        s.store_name,
        s.store_type,
        s.date_opened,
        COALESCE(c.sign_up_channel, 'Unknown') AS sign_up_channel,
        CASE
            WHEN o.order_date BETWEEN '2026-08-01' AND '2026-09-30'
                THEN 'Period 1 (Aug-Sep)'
            WHEN o.order_date BETWEEN '2026-10-01' AND '2026-11-30'
                THEN 'Period 2 (Oct-Nov)'
        END AS period
    FROM orders o
    LEFT JOIN stores s ON o.store_code = s.store_code
    LEFT JOIN customers c ON o.customer_id = c.customer_id
    WHERE o.order_date BETWEEN '2026-08-01' AND '2026-11-30'
),
cluster_rate AS (
    SELECT
        100.0 * SUM(CASE WHEN status = 'cancelled' THEN 1 ELSE 0 END)
        / COUNT(*) AS rate
    FROM period_orders
    WHERE period = 'Period 2 (Oct-Nov)'
),
store_rates AS (
    SELECT
        store_code,
        store_name,
        date_opened,
        COUNT(*) AS total_orders,
        100.0 * SUM(CASE WHEN status = 'cancelled' THEN 1 ELSE 0 END)
        / COUNT(*) AS cancellation_rate
    FROM period_orders
    WHERE period = 'Period 2 (Oct-Nov)'
    GROUP BY store_code, store_name, date_opened
),
customer_spend AS (
    SELECT
        customer_id,
        SUM(order_value) AS delivered_spend
    FROM orders
    WHERE status = 'delivered'
      AND customer_id IS NOT NULL
    GROUP BY customer_id
)
SELECT
    'Period 2 orders outside Dark Store + Website' AS fact,
    'Oct-Nov 2026' AS scope,
    CAST(COUNT(*) AS TEXT) AS value,
    'sql/08_extra_facts.sql' AS source
FROM period_orders
WHERE period = 'Period 2 (Oct-Nov)'
  AND NOT (store_type = 'Dark Store' AND sign_up_channel = 'website')

UNION ALL

SELECT
    'Period 2 cancellations outside Dark Store + Website',
    'Oct-Nov 2026',
    CAST(
        SUM(CASE WHEN status = 'cancelled' THEN 1 ELSE 0 END)
        || ' out of ' || COUNT(*) || ' orders; '
        || ROUND(
            100.0 * SUM(CASE WHEN status = 'cancelled' THEN 1 ELSE 0 END)
            / COUNT(*), 1
        ) || '%'
        AS TEXT
    ),
    'sql/08_extra_facts.sql'
FROM period_orders
WHERE period = 'Period 2 (Oct-Nov)'
  AND NOT (store_type = 'Dark Store' AND sign_up_channel = 'website')

UNION ALL

SELECT
    'Mean rating for delivered orders',
    period,
    CAST(ROUND(AVG(CAST(rating AS REAL)), 2) AS TEXT),
    'sql/08_extra_facts.sql'
FROM period_orders
WHERE status = 'delivered'
  AND rating IS NOT NULL
GROUP BY period

UNION ALL

SELECT
    'Cancelled orders with a delivery date',
    'All clean orders',
    CAST(COUNT(*) AS TEXT),
    'sql/08_extra_facts.sql'
FROM orders
WHERE status = 'cancelled'
  AND delivery_date IS NOT NULL

UNION ALL

SELECT
    'Stores below Period 2 cluster cancellation rate',
    'At least 20 orders in Oct-Nov',
    GROUP_CONCAT(
        store_name || ' (' || ROUND(cancellation_rate, 1)
        || '%; opened ' || date_opened || ')',
        '; '
    ),
    'sql/08_extra_facts.sql'
FROM store_rates
WHERE total_orders >= 20
  AND cancellation_rate < (SELECT rate FROM cluster_rate)

UNION ALL

SELECT
    'Average delivered spend per registered customer',
    'Customers with at least one delivered order; all clean orders',
    CAST(ROUND(AVG(delivered_spend), 2) AS TEXT),
    'sql/08_extra_facts.sql'
FROM customer_spend;
