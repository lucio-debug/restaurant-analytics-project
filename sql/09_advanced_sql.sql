--=============================================================
-- : ADVANCED SQL 1    
-- : Classify the customer satisfaction using Case!
--=============================================================
SELECT
    review_id,
    customer_name,
    rating,
    CASE 
        WHEN rating = 5 THEN  'Excellent'
        WHEN rating = 4 THEN  'Good'
        WHEN rating = 3 THEN  'Average'
        WHEN rating = 2 THEN  'Poor'
        WHEN rating = 1 THEN  'Needs improvement'
    END AS satisfaction_category
FROM restaurant_reviews;
--====================================================================
-- Summarizing Category
--===================================================================
SELECT
    CASE 
        WHEN rating = 5 THEN  'Excellent'
        WHEN rating = 4 THEN  'Good'
        WHEN rating = 3 THEN  'Average'
        WHEN rating = 2 THEN  'Poor'
        WHEN rating = 1 THEN  'Needs improvement'
    END AS satisfaction_level,
    COUNT(*) AS total_reviews,
    ROUND(AVG(rating), 2) AS average_rating
FROM restaurant_reviews
GROUP BY satisfaction_level
ORDER BY average_rating DESC;
--====================================================================
-- ADVANCED SQL 2
-- Prize Categories of meals
--===================================================================
SELECT
    CASE WHEN meal_amount < 3500 THEN 'Budget'
         WHEN meal_amount BETWEEN 3500 AND 6000 
         THEN 'Standard'
         ELSE 'Premium'
    END AS price_category,
    COUNT(*) AS total_orders,
    ROUND(AVG(meal_amount),2) AS average_meal_price,
    ROUND(SUM(sum_meal_ordered),2) AS total_revenue
FROM restaurant_reviews
GROUP BY price_category
ORDER BY total_revenue DESC;
--==========================
SELECT min(meal_amount) as minimum, 
    max(meal_amount) as maximum,
    round(avg(meal_amount),2) avg_meal
from restaurant_reviews;
--=============================================================
-- : ADVANCED SQL 3  
-- :Customer Value Segmentation
--=============================================================
SELECT
    DISTINCT customer_name,
    CASE 
        WHEN sum_meal_ordered < 50000 THEN  'Bronze'
        WHEN sum_meal_ordered BETWEEN 50000 AND 100000 THEN 'Silver'
        WHEN sum_meal_ordered BETWEEN 100001 AND 150000 THEN 'Gold'
        ELSE 'Platinum'
    END AS customer_tier,
    COUNT(*) AS total_customers,
    ROUND(AVG(sum_meal_ordered), 2) AS average_spending
FROM restaurant_reviews
GROUP BY customer_name, customer_tier
ORDER BY average_spending DESC;
--===========================================================================
SELECT min(sum_meal_ordered) as min_meal,
    max(sum_meal_ordered) max_meal,
    ROUND(avg(sum_meal_ordered),2) avg_meal
FROM restaurant_reviews;
--=============================================================
-- : ADVANCED SQL 4  
-- : Handling Missing Reviews
--=============================================================
SELECT
    review_id,
     customer_name,
     COALESCE(review_text, 'No Review Submitted') AS review,
    rating
 FROM restaurant_reviews;
--=============================================================
SELECT
    review_id,
     COALESCE(customer_name, 'Unkown customer') AS customer_name,
    rating
 FROM restaurant_reviews;
 --========================================================
 SELECT
    COUNT(*) AS missing_reviews
FROM restaurant_reviews
WHERE review_text IS NULL;
 --========================================================
 SELECT
    COUNT(*) AS missing_names
FROM restaurant_reviews
WHERE customer_name IS NULL;
--=============================================================
-- : ADVANCED SQL 5
-- Revenue by location
--=============================================================
WITH location_summary AS(
    SELECT
        restaurant_location,
        COUNT(*) AS total_orders, 
        ROUND(SUM(sum_meal_ordered),2) AS total_revenue,
        ROUND(AVG(rating), 2) AS average_rating
    FROM restaurant_reviews
    GROUP BY restaurant_location
)

SELECT *
FROM location_summary
ORDER BY total_revenue DESC;
--=============================================================
-- : ADVANCED SQL 6
-- Order sizes
--=============================================================
SELECT
    CASE WHEN number_ordered <= 5 THEN 'Small Order'
         WHEN number_ordered <= 10 THEN 'Medium Order'
    ELSE 'Large Order'
    END AS order_sizes,
    count(number_ordered) number_ordered
FROM restaurant_reviews
GROUP BY order_sizes;
--=============================================================
SELECT
    min(number_ordered) min_order,
    max(number_ordered) max_order,
    round(avg(number_ordered)) avg_order
FROM restaurant_reviews;
--=============================================================
-- : ADVANCED SQL 7
-- Revenue Category
--=============================================================
SELECT
    CASE WHEN sum_meal_ordered <= 34801 THEN 'Low Revenue'
         WHEN sum_meal_ordered <= 70000 THEN 'Medium Revenue'
    ELSE 'High Revenue'
    END AS Revenue_sizes,
    count(sum_meal_ordered) total_meal_ordered
FROM restaurant_reviews
GROUP BY  Revenue_sizes;
--=============================================================
SELECT
min(sum_meal_ordered) min_order,
    max(sum_meal_ordered) max_order,
    round(avg(sum_meal_ordered)) avg_order
FROM restaurant_reviews;
--=============================================================
-- : ADVANCED SQL 8
-- TOP SELLING MEAL
--=============================================================
WITH top_selling_meal AS (
    SELECT meal_type,
    ROUND(SUM(sum_meal_ordered),2) Revenue
    FROM restaurant_reviews
    GROUP BY meal_type
)
SELECT meal_type,
    Revenue
FROM top_selling_meal
ORDER BY Revenue DESC;
--=============================================================
-- : ADVANCED SQL 9
-- : Customer spending summary
--=============================================================
WITH spending_summary AS (
    SELECT customer_name,
    ROUND(SUM(sum_meal_ordered),2) AS total_spent,
    SUM(number_ordered) AS orders,
    ROUND(AVG(rating),2) AS avg_rating
    FROM restaurant_reviews
    GROUP BY customer_name
)
SELECT customer_name,
    total_spent,
    orders,
    avg_rating
FROM spending_summary
ORDER BY total_spent DESC;
--=============================================================
-- : ADVANCED SQL 10
-- : Delivery summary
--=============================================================
WITH delivery_summary AS(
    SELECT delivery_type,
    SUM(number_ordered) AS orders,
    ROUND(AVG(rating),2) AS avg_rating,
    ROUND(SUM(sum_meal_ordered),2) Revenue
    FROM restaurant_reviews
    GROUP BY delivery_type
)
SELECT *
FROM delivery_summary
ORDER BY Revenue DESC;
--=============================================================
-- : ADVANCED SQL 11
-- : Monthly Revenue Summary
--=============================================================
WITH monthly_revenue AS (
    SELECT
        DATE_TRUNC('month', review_date)::date AS month,
        ROUND(SUM(sum_meal_ordered), 2) AS revenue,
        ROUND(AVG(rating),2) AS avg_rating
    FROM restaurant_reviews
    GROUP BY month
)
SELECT *
FROM monthly_revenue
ORDER BY month;
--=============================================================
-- : ADVANCED SQL 12
-- : Meals with above average revenue
--=============================================================
SELECT 
    meal_type,
    ROUND(SUM(sum_meal_ordered), 2) AS revenue
FROM restaurant_reviews
GROUP BY meal_type
HAVING SUM(sum_meal_ordered) > (
    SELECT AVG(meal_revenue)
    FROM (
        SELECT SUM(sum_meal_ordered) AS meal_revenue
        FROM restaurant_reviews
        GROUP BY meal_type
    ) AS meal_totals
)
ORDER BY revenue DESC;
--=============================================================
-- : ADVANCED SQL 13
-- : Customers who spends above average
--=============================================================
SELECT
    customer_name,
    ROUND(SUM(sum_meal_ordered), 2) AS revenue
FROM restaurant_reviews
GROUP BY customer_name
HAVING SUM(sum_meal_ordered) > (
    SELECT avg(meal_revenue)
    FROM (
        SELECT SUM(sum_meal_ordered) AS meal_revenue
        FROM restaurant_reviews
        GROUP BY customer_name
    )AS meal_orders
)
ORDER BY revenue DESC;
--=============================================================
-- : ADVANCED SQL 14
-- : Which branches perform above average
--=============================================================
SELECT
    restaurant_location,
    ROUND(SUM(sum_meal_ordered), 2) AS revenue
FROM restaurant_reviews
GROUP BY restaurant_location
HAVING SUM(sum_meal_ordered) > (
    SELECT avg(meal_revenue)
    FROM (
        SELECT SUM(sum_meal_ordered) AS meal_revenue
        FROM restaurant_reviews
        GROUP BY  restaurant_location
    )AS meal_orders
)
ORDER BY revenue DESC;
--=============================================================
-- : ADVANCED SQL 15
-- : Which reviews has higher than average ratings?
--=============================================================
SELECT
    review_id,
    customer_name,
    rating,
    (
        SELECT ROUND(AVG(rating),2)
        FROM restaurant_reviews
    ) AS overall_average_rating
FROM restaurant_reviews
WHERE rating > (
    SELECT AVG(rating)
    FROM restaurant_reviews
)
ORDER BY rating DESC;
--=============================================================
-- : ADVANCED SQL 16
-- : Rank customers by spending
--=============================================================
SELECT
    customer_name,
    ROUND(SUM(sum_meal_ordered), 2) AS total_spent,
    RANK() OVER (ORDER BY SUM(sum_meal_ordered) DESC) 
    AS spending_rank
FROM restaurant_reviews
GROUP BY customer_name
ORDER BY spending_rank;
--=============================================================
-- : ADVANCED SQL 17
-- : Rank restaurant branches by revenue
--=============================================================
SELECT
    restaurant_location,
    ROUND(SUM(sum_meal_ordered), 2) AS revenue,
    RANK() OVER (ORDER BY SUM(sum_meal_ordered) DESC)
    AS location_rank
FROM restaurant_reviews
GROUP BY restaurant_location
ORDER BY location_rank;
--=============================================================
-- : ADVANCED SQL 18
-- : Rank meals by popularity
--=============================================================
SELECT
    meal_type,
    ROUND(SUM(number_ordered), 2) AS number_of_orders,
    DENSE_RANK() OVER (ORDER BY SUM(number_ordered) DESC)
    AS meal_rank
FROM restaurant_reviews
GROUP BY meal_type
ORDER BY meal_rank;
--=============================================================
-- : ADVANCED SQL 19
-- : Asigning row numbers to every review
--=============================================================
SELECT 
ROW_NUMBER() OVER (ORDER BY review_date, review_id) 
    AS row_num,
    review_id,
    customer_name,
    review_text,
    rating,
    review_date
FROM restaurant_reviews
ORDER BY row_num;
--=============================================================
-- : ADVANCED SQL 20
-- : Running revenue total
--=============================================================
WITH monthly_revenue AS (
    SELECT
    DATE_TRUNC('month', review_date)::date AS month,
    SUM(sum_meal_ordered) AS revenue
FROM restaurant_reviews
GROUP BY month
)
SELECT
    month,
    ROUND(revenue, 2) AS revenue,
    ROUND(SUM(revenue) OVER (ORDER BY month), 2) 
    AS running_revenue
FROM monthly_revenue
ORDER BY month;
--=============================================================
-- : ADVANCED SQL 21
-- : Highest spending customer in every location
--=============================================================
WITH customer_totals AS(
    SELECT 
    restaurant_location,
    customer_name,
    ROUND(SUM(sum_meal_ordered), 2) AS total_spent
FROM restaurant_reviews
GROUP BY restaurant_location, customer_name
),
ranked AS (
    SELECT
    restaurant_location,
    customer_name,
    total_spent,
    RANK() OVER(
        PARTITION BY restaurant_location
        ORDER BY total_spent DESC
    ) AS location_rank
    FROM customer_totals
)
SELECT *
FROM ranked
WHERE location_rank = 1
ORDER BY total_spent DESC;
--=============================================================
-- : ADVANCED SQL 22
-- : Best rated meal in every Branch
--=============================================================
WITH best_meal AS(
    SELECT
    restaurant_location,
    meal_type,
    ROUND(AVG(rating), 2) AS avg_rating
FROM restaurant_reviews
GROUP BY restaurant_location, meal_type
),
ranking AS (
    SELECT
    restaurant_location,
    meal_type,
    avg_rating,
    RANK() OVER(
        PARTITION BY restaurant_location
        ORDER BY avg_rating DESC
    ) AS meal_rank
    FROM best_meal
)
SELECT *
FROM ranking
WHERE meal_rank = 1
ORDER BY avg_rating DESC;
--=============================================================
-- : ADVANCED SQL 23
-- : Create a view for Executive Dashboard KPIs
--=============================================================
DROP VIEW IF EXISTS executive_dashboard_kpis;
CREATE OR REPLACE VIEW executive_dashboard_kpis AS
WITH monthly_repeat AS (
    SELECT month, COUNT(*) AS repeat_customers
    FROM(
        SELECT DATE_TRUNC('month', review_date)::date AS month,
            customer_name
        FROM restaurant_reviews
        GROUP BY 1, 2
        HAVING COUNT(*) > 1
    ) t 
    GROUP BY month
)
SELECT 
    ROW_NUMBER() OVER (ORDER BY DATE_TRUNC('month', r.review_date)::date) AS row_num,
    DATE_TRUNC('month', r.review_date)::date AS month,
    restaurant_location,
    ROUND(SUM(sum_meal_ordered),2) AS total_revenue,
    COUNT(*)                       AS total_orders,
    SUM(number_ordered)            AS total_meals_sold,
    ROUND(AVG(sum_meal_ordered),2) AS average_order_value,
    COUNT(DISTINCT customer_name)  AS unique_customers,
    ROUND(AVG(rating),2)           AS average_rating,
    ROUND(COUNT(CASE WHEN rating = 5 THEN 1 END) *100.0/
        COUNT(*),2) AS five_star_pct,
    ROUND(COUNT(CASE WHEN rating >= 4 THEN 1 END) *100.0/
        COUNT(*),2) AS positive_review_pct,
    ROUND(COUNT(CASE WHEN rating <= 2 THEN 1 END) *100.0/
        COUNT(*),2) AS Negative_review_pct,
    COALESCE(m.repeat_customers, 0)
   FROM restaurant_reviews r
   LEFT JOIN monthly_repeat m 
   ON m.month = DATE_TRUNC('month', r.review_date)::date
   GROUP BY DATE_TRUNC('month', r.review_date)::date, m.repeat_customers,
   r.restaurant_location;
SELECT * FROM executive_dashboard_kpis;
--=============================================================
-- : ADVANCED SQL 24
-- : Create a sales Dashboard view
--=============================================================
DROP VIEW IF EXISTS sales_dashboard;
CREATE OR REPLACE VIEW sales_dashboard AS
SELECT
    DATE_TRUNC('month', review_date)::date   AS month,
    restaurant_location,
    meal_type,
    delivery_type,
    ROUND(AVG(sum_meal_ordered),2) AS avg_revenue,
    ROUND(SUM(sum_meal_ordered), 2)          AS revenue,
    COUNT(*)                                 AS total_orders,
    SUM(number_ordered)                      AS meals_sold,
    ROUND(AVG(sum_meal_ordered), 2)          AS avg_order_value
FROM restaurant_reviews
GROUP BY
    DATE_TRUNC('month', review_date)::date,
    restaurant_location,
    meal_type,
    delivery_type;
SELECT * FROM sales_dashboard;
--=============================================================
-- : ADVANCED SQL 25
-- : Create a customer dashboard
--=============================================================
DROP VIEW IF EXISTS customer_dashboard;
CREATE OR REPLACE VIEW customer_dashboard AS
WITH customer_spend AS (
    SELECT
        DATE_TRUNC('month', review_date):: date AS month,
        customer_name,
        ROUND(SUM(sum_meal_ordered),2) AS total_spent,
        COUNT(*) AS total_orders,
        SUM(number_ordered) AS total_meals_ordered,
        ROUND(AVG(sum_meal_ordered),2) AS avg_meal_ordered,
        COUNT(DISTINCT customer_name)            AS unique_customer
    FROM restaurant_reviews
    GROUP BY 1,
        customer_name
),
ranked_customers AS (
    SELECT *,
        NTILE(4) OVER ( PARTITION BY month
            ORDER BY total_spent DESC) AS spending_quartile
    FROM customer_spend
)
SELECT 
ROW_NUMBER() OVER (ORDER BY month, total_spent DESC) AS row_num,
    month,
    customer_name,
    total_spent,
    total_orders,
    total_meals_ordered,
    unique_customer,
    CASE spending_quartile
        WHEN 1 THEN 'Platinum'
        WHEN 2 THEN 'Gold'
        WHEN 3 THEN 'Silver'
        ELSE 'Bronze'
    END AS customer_tier
FROM ranked_customers;
SELECT * FROM customer_dashboard;
--=============================================================
-- : ADVANCED SQL 26
-- : Create a review dashboard
--=============================================================
DROP VIEW IF EXISTS review_dashboard;
CREATE VIEW review_dashboard AS
SELECT
ROW_NUMBER() OVER( 
    ORDER BY DATE_TRUNC('month', review_date)::date, restaurant_location
)   AS row_num,
    DATE_TRUNC('month', review_date)::date AS month,
    CASE 
        WHEN rating = 5 THEN  'Excellent'
        WHEN rating = 4 THEN  'Good'
        WHEN rating = 3 THEN  'Average'
        WHEN rating = 2 THEN  'Poor'
        WHEN rating = 1 THEN  'Needs improvement'
    END AS satisfaction_category,
    restaurant_location,
    meal_type,
    rating,
     delivery_type,
    COUNT(*) AS total_reviews,
    ROUND(AVG(rating),2) AS avg_rating,
    COUNT(*) FILTER (WHERE rating >= 4) AS positive_reviews,
    COUNT(*) FILTER (WHERE rating = 3) AS neutral_reviews,
    COUNT(*) FILTER (WHERE rating <= 2) AS negative_reviews,
    ROUND(100.0 * COUNT(*) FILTER (WHERE rating >= 4)/ COUNT(*),1)
    AS positive_pct
FROM restaurant_reviews
GROUP BY 
     DATE_TRUNC('month', review_date)::date,
     satisfaction_category,
    restaurant_location,
    meal_type,
    rating,
    delivery_type;

  SELECT * FROM review_dashboard;
--=============================================================
-- : ADVANCED SQL 26
-- : Create a location dashboard
--=============================================================
DROP VIEW IF EXISTS location_dashboard;
CREATE VIEW location_dashboard AS
SELECT
ROW_NUMBER() OVER( 
    ORDER BY DATE_TRUNC('month', review_date)::date, restaurant_location
)                                            AS row_num,
    DATE_TRUNC('month', review_date)::date   AS month,
    restaurant_location,
    delivery_type,
    ROUND(SUM(sum_meal_ordered), 2)          AS total_revenue,
    COUNT(*)                                 AS total_orders,
    SUM(number_ordered)                      AS meals_sold,
    ROUND(AVG(sum_meal_ordered),2)           AS avg_order_value,
    ROUND(AVG(rating),2)                     AS avg_rating,
    COUNT(DISTINCT customer_name)            AS unique_customer
FROM restaurant_reviews
GROUP BY 
    DATE_TRUNC('month', review_date)::date,
    restaurant_location,
     delivery_type;
SELECT * FROM location_dashboard;
--=============================================================
-- : ADVANCED SQL 27
-- : Summarizing the Dashboard
--=============================================================
WITH location_summary AS (
    SELECT 
        restaurant_location,
        ROUND(SUM(sum_meal_ordered),2) AS total_revenue,
        COUNT(*)                                 AS total_orders,
        ROUND(AVG(rating),2)                     AS avg_rating
    FROM restaurant_reviews
    GROUP BY restaurant_location
)
SELECT
    restaurant_location,
    total_revenue,
    avg_rating,
    RANK() OVER(ORDER BY total_revenue DESC) AS revenue_rank,
    CASE 
        WHEN avg_rating >= 4.5 THEN 'Excellent'
        WHEN avg_rating >= 4.0 THEN 'Good'
        WHEN avg_rating >= 3.0 THEN 'Average'
        ELSE 'Needs Improvement'
    END AS customer_satisfaction
FROM location_summary
ORDER BY revenue_rank;