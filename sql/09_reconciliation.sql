
WITH checks AS (
    SELECT
        'All clean orders' AS check_name,
        1587 AS expected,
        COUNT(*) AS actual
    FROM orders

    UNION ALL

    SELECT
        'Period 1 orders',
        700,
        COUNT(*)
    FROM orders
    WHERE order_date BETWEEN '2026-08-01' AND '2026-09-30'

    UNION ALL

    SELECT
        'Period 2 orders',
        887,
        COUNT(*)
    FROM orders
    WHERE order_date BETWEEN '2026-10-01' AND '2026-11-30'

    UNION ALL

    SELECT
        'Period 1 cancellations',
        41,
        COUNT(*)
    FROM orders
    WHERE order_date BETWEEN '2026-08-01' AND '2026-09-30'
      AND status = 'cancelled'

    UNION ALL

    SELECT
        'Period 2 cancellations',
        121,
        COUNT(*)
    FROM orders
    WHERE order_date BETWEEN '2026-10-01' AND '2026-11-30'
      AND status = 'cancelled'

    UNION ALL

    SELECT
        'Period 1 delivered orders',
        659,
        COUNT(*)
    FROM orders
    WHERE order_date BETWEEN '2026-08-01' AND '2026-09-30'
      AND status = 'delivered'

    UNION ALL

    SELECT
        'Period 2 delivered orders',
        766,
        COUNT(*)
    FROM orders
    WHERE order_date BETWEEN '2026-10-01' AND '2026-11-30'
      AND status = 'delivered'

    UNION ALL

    SELECT
        'Period 2 Dark Store + Website orders',
        168,
        COUNT(*)
    FROM orders o
    JOIN stores s ON o.store_code = s.store_code
    JOIN customers c ON o.customer_id = c.customer_id
    WHERE o.order_date BETWEEN '2026-10-01' AND '2026-11-30'
      AND s.store_type = 'Dark Store'
      AND c.sign_up_channel = 'website'

    UNION ALL

    SELECT
        'Period 2 Dark Store + Website cancellations',
        80,
        COUNT(*)
    FROM orders o
    JOIN stores s ON o.store_code = s.store_code
    JOIN customers c ON o.customer_id = c.customer_id
    WHERE o.order_date BETWEEN '2026-10-01' AND '2026-11-30'
      AND s.store_type = 'Dark Store'
      AND c.sign_up_channel = 'website'
      AND o.status = 'cancelled'

    UNION ALL

    SELECT
        'Period 2 orders outside Dark Store + Website',
        719,
        COUNT(*)
    FROM orders o
    LEFT JOIN stores s ON o.store_code = s.store_code
    LEFT JOIN customers c ON o.customer_id = c.customer_id
    WHERE o.order_date BETWEEN '2026-10-01' AND '2026-11-30'
      AND NOT (
          s.store_type = 'Dark Store'
          AND COALESCE(c.sign_up_channel, 'Unknown') = 'website'
      )

    UNION ALL

    SELECT
        'Period 2 cancellations outside Dark Store + Website',
        41,
        COUNT(*)
    FROM orders o
    LEFT JOIN stores s ON o.store_code = s.store_code
    LEFT JOIN customers c ON o.customer_id = c.customer_id
    WHERE o.order_date BETWEEN '2026-10-01' AND '2026-11-30'
      AND NOT (
          s.store_type = 'Dark Store'
          AND COALESCE(c.sign_up_channel, 'Unknown') = 'website'
      )
      AND o.status = 'cancelled'
)
SELECT
    check_name,
    expected,
    actual,
    actual - expected AS difference
FROM checks;
