
WITH revenue AS (
    SELECT
        DATE_TRUNC(DATE(created_at), MONTH) AS month,
        SUM(sale_price) AS monthly_revenue,
        COUNT(DISTINCT order_id) AS order_count,
        SAFE_DIVIDE(
            SUM(sale_price),
            COUNT(DISTINCT order_id)
        ) AS average_order_value

    FROM `bigquery-public-data.thelook_ecommerce.order_items`

    -- Exclude cancelled and returned items.
    WHERE status NOT IN ('cancelled', 'returned')

    GROUP BY month
)

SELECT
    month,
    monthly_revenue,
    order_count,
    average_order_value,

    LAG(monthly_revenue) OVER (
        ORDER BY month
    ) AS previous_month_revenue,

    SAFE_DIVIDE(
        monthly_revenue - LAG(monthly_revenue) OVER (
            ORDER BY month
        ),
        LAG(monthly_revenue) OVER (
            ORDER BY month
        )
    ) * 100 AS mom_percent_change

FROM revenue
ORDER BY month;
