--=============================================================
-- : DAHSBOARD 1    
-- : Executive Dashboard!
--=============================================================
--=============================================================
-- : KPI CARD 1
-- : Total Revenue
--=============================================================
SELECT 
   ROUND(SUM(sum_meal_ordered), 2) AS total_revenue
FROM restaurant_reviews;
--=============================================================
-- : KPI CARD 2
-- : Total Orders
--=============================================================
SELECT 
   COUNT(*) AS total_orders
FROM restaurant_reviews;
--=============================================================
-- : KPI CARD 3
-- : Total meals sold
--=============================================================
SELECT 
   SUM(number_ordered) AS total_meals_sold
FROM restaurant_reviews;
--=============================================================
-- : KPI CARD 4
-- : Total Customers
--=============================================================
SELECT 
   COUNT(DISTINCT customer_name) AS total_customers
FROM restaurant_reviews;
--=============================================================
-- : KPI CARD 5
-- : Average Rating
--=============================================================
SELECT 
   ROUND(AVG(rating),2) AS avg_rating
FROM restaurant_reviews;
--=============================================================
-- : KPI CARD 6
-- : Average Order Value
--=============================================================
SELECT 
   ROUND(AVG(sum_meal_ordered),2) AS avg_order_value
FROM restaurant_reviews;
--=============================================================
-- : KPI CARD 7
-- : Five Star Percentage
--=============================================================
SELECT 
   ROUND(COUNT( 
   CASE WHEN rating = 5 THEN 1
   END
   ) * 100.0 / COUNT(*),2) AS five_star_pct
FROM restaurant_reviews;
--=============================================================
-- : KPI CARD 8
-- : Average meals per order
--=============================================================
SELECT
ROUND(
    SUM(number_ordered)::NUMERIC
    / COUNT(*), 2
)AS avg_meals_per_order
FROM restaurant_reviews;
--=============================================================
-- : DAHSBOARD 2   
-- : Sales Performance
--=============================================================
--=============================================================
-- : Business Question 1    
-- :Top selling meals
--=============================================================
SELECT 
    meal_type,
    ROUND(SUM(sum_meal_ordered), 2) AS total_revenue
FROM restaurant_reviews
GROUP BY meal_type
ORDER BY total_revenue DESC;

--=============================================================
-- : Business Question 2    
-- :Lowest selling meal
--=============================================================
SELECT 
    meal_type,
    ROUND(SUM(sum_meal_ordered), 2) AS total_revenue
FROM restaurant_reviews
GROUP BY meal_type
ORDER BY total_revenue ASC;

--=============================================================
-- : Business Question 3  
-- :Revenue by meal
--=============================================================
SELECT 
    meal_type,
    ROUND(SUM(sum_meal_ordered), 2) AS total_revenue    
FROM restaurant_reviews
GROUP BY meal_type 
ORDER BY total_revenue DESC;
--=============================================================
-- : Business Question 4
-- : Revenue contribution(%)
--=============================================================
SELECT 
    meal_type,
    ROUND(SUM(sum_meal_ordered), 2) AS total_revenue,
    ROUND((SUM(sum_meal_ordered) * 100.0 / 
        (SELECT SUM(sum_meal_ordered) 
        FROM restaurant_reviews)), 2) 
        AS revenue_contribution_percentage
FROM restaurant_reviews
GROUP BY meal_type
ORDER BY revenue_contribution_percentage DESC;
--=============================================================
-- : Business Question 5
-- :Average rating by meal type
--=============================================================
SELECT 
    meal_type,
    ROUND(AVG(rating), 2) AS average_rating 
FROM restaurant_reviews
GROUP BY meal_type
ORDER BY average_rating DESC;
--=============================================================
-- : Business Question 6
-- : What is the delivery vs Dine-in revenue?
--=============================================================
SELECT
    delivery_type,
    SUM(sum_meal_ordered) AS Revenue
FROM restaurant_reviews
WHERE delivery_type IN ('Delivery', 'Dine-in')
GROUP BY delivery_type;
--=============================================================
-- : DAHSBOARD 3  
-- : Customer Analytics
--=============================================================
--=============================================================
-- : Business Question 1    
-- : top 10 customers
--=============================================================
SELECT 
    customer_name,
    SUM(sum_meal_ordered) AS sum_meal_ordered
FROM restaurant_reviews
GROUP BY customer_name
ORDER BY sum_meal_ordered DESC
LIMIT 10;
--=============================================================
-- : Business Question 2
-- :  customer ranking
--=============================================================
SELECT
    customer_name,
    SUM(sum_meal_ordered) AS total_spent,
    RANK() OVER (ORDER BY SUM(sum_meal_ordered) DESC) 
    AS customer_rank
FROM restaurant_reviews
GROUP BY customer_name
ORDER BY customer_rank;
--=============================================================
-- : Business Question 3
-- : Average customer spending
--=============================================================
SELECT 
    ROUND(AVG(total_spent), 2) AS average_customer_spend
FROM (SELECT customer_name, SUM(sum_meal_ordered) AS total_spent
    FROM restaurant_reviews
    GROUP BY customer_name)
AS customer_totals;
--=============================================================
-- : Business Question 4
-- : Customer lifetime value (simulated)
--=============================================================
SELECT
    customer_name,
    ROUND(AVG(sum_meal_ordered), 2) AS avg_order_value,
    COUNT(*) AS visits_per_year,
    ROUND(SUM(sum_meal_ordered) * 3, 2) AS simulated_lifetime_value
FROM restaurant_reviews
GROUP BY customer_name
ORDER BY simulated_lifetime_value;
--=============================================================
-- : Business Question 5
-- : Who are the repeat customers?
--=============================================================
SELECT
    customer_name,
    SUM(number_ordered) AS total_orders
FROM restaurant_reviews
GROUP BY customer_name
ORDER BY total_orders DESC;
--=============================================================
-- : Business Question 6
-- : Customer Segments
--=============================================================
WITH customer_spend AS (
    SELECT
        customer_name,
        ROUND(SUM(sum_meal_ordered),2) AS total_spent,
        SUM(number_ordered) AS total_orders
        FROM restaurant_reviews
        GROUP BY customer_name
),
ranked AS (
    SELECT *, 
    NTILE(4) OVER (ORDER BY total_spent DESC) AS quartile
    FROM customer_spend
)
SELECT
    customer_name,
    total_spent,
    total_orders,
    CASE quartile
        WHEN 1 THEN 'Platinum'
        WHEN 2 THEN 'Gold'
        WHEN 3 THEN 'Silver'
        ELSE 'Bronze'
    END AS customer_tier
FROM ranked
ORDER BY total_spent DESC;
--=============================================================
-- : DAHSBOARD 4
-- : Branch performance
--=============================================================
--=============================================================
-- : Business Question 1    
-- : Revenue By Location
--=============================================================
SELECT
    restaurant_location,
    ROUND(SUM(sum_meal_ordered), 2) AS revenue
FROM restaurant_reviews
GROUP BY restaurant_location
ORDER BY revenue DESC;
--=============================================================
-- : Business Question 2   
-- : Orders by Branch
--=============================================================
SELECT
    restaurant_location,
   COUNT(*) AS total_orders
FROM restaurant_reviews
GROUP BY restaurant_location
ORDER BY total_orders DESC;
--=============================================================
-- : Business Question 3
-- : Which branch is the best
--=============================================================
SELECT DISTINCT
    restaurant_location,
    ROUND(AVG(rating), 2) AS rating
FROM restaurant_Reviews
GROUP BY restaurant_location
ORDER BY rating DESC
LIMIT 1;
--=============================================================
-- : Business Question 4
-- : Which branch is the weakest branch?
--=============================================================
SELECT DISTINCT
    restaurant_location,
    ROUND(AVG(rating), 2) AS rating
FROM restaurant_Reviews
GROUP BY restaurant_location
ORDER BY rating ASC
LIMIT 1;
--=============================================================
-- : Business Question 5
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
-- : Business Question 6
-- : Average Order value by branch
--=============================================================
SELECT
    restaurant_location,
    ROUND(AVG(sum_meal_ordered), 2) AS avg_order_value
FROM restaurant_reviews
GROUP BY restaurant_location
ORDER BY avg_order_value DESC;

--=============================================================
-- : DAHSBOARD 5
-- : Customer Satisfaction
--=============================================================
--=============================================================
-- : Business Question 1
-- : Rating Distribution
--=============================================================
SELECT
    rating,
    COUNT(*) review_count
    FROM restaurant_reviews
    GROUP BY rating
    ORDER BY rating;
--=============================================================
-- : Business Question 2
-- : Satisfaction category
--=============================================================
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
--=============================================================
-- : Business Question 3   
-- : Positive VS negative reviews
--=============================================================
SELECT
CASE 
    WHEN rating >= 4 THEN 'Positive'
    WHEN rating = 3 THEN 'Neutral'
    ELSE 'Negative'
END AS sentiment,
COUNT(*) AS review_count
FROM restaurant_reviews
GROUP BY sentiment;
--=============================================================
-- : Business Question 4
-- : average meal rating
--=============================================================
SELECT 
    meal_type,
    ROUND(AVG(rating), 2) AS avg_rating
FROM restaurant_reviews
GROUP BY meal_type
ORDER BY avg_rating DESC;
--=============================================================
-- : Business Question 5
-- : Average rating by location
--=============================================================
SELECT
    restaurant_location,
     ROUND(AVG(rating), 2) AS avg_rating
FROM restaurant_reviews
GROUP BY restaurant_location
ORDER BY avg_rating DESC;
--=============================================================
-- : DAHSBOARD 6
-- : Time Analysis
--=============================================================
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
-- : Orders by month
--=============================================================
SELECT
     DATE_TRUNC('month', review_date)::date AS month,
     COUNT(*) AS total_orders
FROM restaurant_reviews
GROUP BY month
ORDER BY month;
--=============================================================
-- : Business Question 3
-- : Sales trend over time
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
--=============================================================
-- : Business Question 4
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
-- : Business Question 5
-- : Monthly Rank
--=============================================================
WITH monthly_spend AS (
    SELECT
        DATE_TRUNC('month', review_date)::date AS month,
        customer_name,
        ROUND(SUM(sum_meal_ordered), 2) AS total_spent,
        COUNT(*) AS total_orders
    FROM restaurant_reviews
    GROUP BY 
        DATE_TRUNC('month', review_date)::date,
        customer_name
)
SELECT
    month,
    customer_name,
    total_spent,
    total_orders,
    RANK() OVER (
        PARTITION BY month
        ORDER BY total_spent DESC
    ) AS monthly_rank
FROM monthly_spend
ORDER BY month, monthly_rank;