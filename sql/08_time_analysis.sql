--=============================================================
-- : Restaurant AI Analytics
-- : 08_time_analysis.sql
-- : Ihuoma Ebere Lucio
-- : Restaurant Customer Satisfaction
--============================================================
--=============================================================
-- : Business Question 1    
-- : What is the Revenue by month?
--=============================================================
SELECT
    DATE_TRUNC('month', review_date)::date AS month,
    ROUND(SUM(sum_meal_ordered), 2) AS revenue
    FROM restaurant_reviews
    GROUP BY month
    ORDER BY month;
--=============================================================
-- : Business Question 2    
-- : What is the Orders by month?
--=============================================================
SELECT
     DATE_TRUNC('month', review_date)::date AS month,
     COUNT(*) AS total_orders
FROM restaurant_reviews
GROUP BY month
ORDER BY month;
--=============================================================
-- : Business Question 3  
-- : What is the Revenue by weekday?
--=============================================================
SELECT 
    TO_CHAR(review_date, 'Day') AS weekday,
    ROUND(SUM(sum_meal_ordered), 2) AS revenue
FROM restaurant_reviews
GROUP BY weekday, EXTRACT(ISODOW FROM review_date)
ORDER BY EXTRACT(ISODOW FROM review_date), revenue DESC;
--=============================================================
-- : Business Question 4
-- : What is the BUsiest day?
--=============================================================
SELECT 
    TO_CHAR(review_date, 'Day') AS weekday,
    COUNT(*) AS total_orders
FROM  restaurant_reviews
GROUP BY weekday
ORDER BY total_orders DESC
LIMIT 1;
--=============================================================
-- : Business Question 5
-- : What is the Quietest day?
--=============================================================
SELECT 
    TO_CHAR(review_date, 'Day') AS weekday,
    COUNT(*) AS total_orders
FROM  restaurant_reviews
GROUP BY weekday
ORDER BY total_orders ASC
LIMIT 1;
--=============================================================
-- : Business Question 6
-- : What is the Sales trend over time?
--=============================================================
WITH monthly_revenue AS (
    SELECT
        DATE_TRUNC('month', review_date)::date AS month,
        ROUND(SUM(sum_meal_ordered), 2) AS revenue
    FROM restaurant_reviews
    GROUP BY month
)
SELECT
    month,
    revenue,
    ROUND(revenue - LAG(revenue) OVER 
    (ORDER BY month), 2) AS change_from_last_month,
    ROUND((revenue - LAG(revenue) OVER w)
    * 100.0 / LAG(revenue) OVER w, 2)AS pct_change
FROM monthly_revenue
WINDOW w AS (ORDER BY month)
ORDER BY month;
