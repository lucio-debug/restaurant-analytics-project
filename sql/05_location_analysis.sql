--=============================================================
-- : Restaurant AI Analytics
-- : 05_location_analysis.sql
-- : Ihuoma Ebere Lucio
-- : Restaurant Branch Performance
--============================================================
--=============================================================
-- : Business Question 1    
-- : What is the Revenue By Location?
--=============================================================
SELECT
    restaurant_location,
    ROUND(SUM(sum_meal_ordered), 2) AS revenue
FROM restaurant_reviews
GROUP BY restaurant_location
ORDER BY revenue DESC;
--=============================================================
-- : Business Question 2   
-- : What are the orders by location?
--=============================================================
SELECT
    restaurant_location,
   COUNT(*) AS total_orders
FROM restaurant_reviews
GROUP BY restaurant_location
ORDER BY total_orders DESC;
--=============================================================
-- : Business Question 3  
-- : What are the meals sold by location?
--=============================================================
SELECT 
    restaurant_location, 
    meal_type,
    SUM(number_ordered) AS  meals_sold
FROM restaurant_reviews
GROUP BY restaurant_location, meal_type
ORDER BY restaurant_location, meals_sold DESC;
--=============================================================
-- : Business Question 4
-- : What are the ratings by location?
--=============================================================
SELECT DISTINCT
    restaurant_location,
    ROUND(AVG(rating), 2) AS rating
FROM restaurant_Reviews
GROUP BY restaurant_location;
--=============================================================
-- : Business Question 5
-- : Which branch is the best branch?
--=============================================================
SELECT DISTINCT
    restaurant_location,
    ROUND(AVG(rating), 2) AS rating
FROM restaurant_Reviews
GROUP BY restaurant_location
ORDER BY rating DESC
LIMIT 1;
--=============================================================
-- : Business Question 6
-- : Which branch is the weakest branch?
--=============================================================
SELECT DISTINCT
    restaurant_location,
    ROUND(AVG(rating), 2) AS rating
FROM restaurant_Reviews
GROUP BY restaurant_location
ORDER BY rating ASC
LIMIT 1;

