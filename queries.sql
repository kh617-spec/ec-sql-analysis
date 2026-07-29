-- EC Dashboard SQL

--総売り上げ
SELECT
    ROUND(SUM(price), 2) AS total_sales
FROM ec_dashboard_data_v2;
------------------------------------------------------

--注文数
SELECT
    COUNT(DISTINCT order_id) AS order_count
FROM ec_dashboard_data_v2;
------------------------------------------------------

--顧客数
SELECT
    COUNT(DISTINCT customer_id) AS customer_count
FROM ec_dashboard_data_v2;
------------------------------------------------------

--客単価
SELECT
    ROUND(
        SUM(price) / COUNT(DISTINCT order_id),
        2
    ) AS average_order_value
FROM ec_dashboard_data_v2;
-------------------------------------------------------

--月別売上
SELECT
    year_month,
    ROUND(SUM(price), 2) AS sales
FROM ec_dashboard_data_v2
GROUP BY year_month
ORDER BY year_month;
-------------------------------------------------------

--カテゴリ別売上TOP10
SELECT
    category_jp,
    ROUND(SUM(price),2) AS sales
FROM ec_dashboard_data_v2
GROUP BY category_jp
ORDER BY sales DESC
LIMIT 10;
-------------------------------------------------------

--州別売上TOP10
SELECT
    customer_state,
    ROUND(SUM(price),2) AS sales
FROM ec_dashboard_data_v2
GROUP BY customer_state
ORDER BY sales DESC
LIMIT 10;
-------------------------------------------------------

--配送遅延率
SELECT
    ROUND(
        100.0 * SUM(
            CASE
                WHEN late_delivery = 'True' THEN 1
                ELSE 0
            END
        ) / COUNT(*),
        2
    ) AS late_delivery_rate
FROM ec_dashboard_data_v2;
