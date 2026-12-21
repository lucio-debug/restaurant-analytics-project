-- Active: 1796966457060@@127.0.0.1@5433@restaurant_ai
--=============================================================
-- : Restaurant AI Analytics
-- : 01_basic_queries.sql
-- : Ihuoma Ebere Lucio
-- : Basic SQL  queries for exploratory analysis
--============================================================

--==========================================================
-- Business Question 1
-- How many reviews exist in the database?
--==========================================================
SELECT 
COUNT(*) AS total_reviews 
FROM restaurant_reviews;

--==========================================================
-- Business Question 2
-- What is the overall rating of the restaurant?
--==========================================================
SELECT
COUNT(*) AS total_reviews,
ROUND(AVG(rating), 2) AS average_rating,
MIN(rating) AS minimum_rating,
MAX(rating) AS maximum_rating
FROM restaurant_reviews;

--==========================================================
-- Business Question 3
-- Which meals generate the most revenue?
--==========================================================
SELECT 
    meal_type,
    COUNT(*) AS total_orders,
    ROUND(SUM(sum_meal_ordered), 2) AS total_revenue,
    SUM(number_ordered) AS total_meals_ordered,
    ROUND(AVG(rating), 2) AS average_rating
FROM restaurant_reviews
GROUP BY meal_type
ORDER BY total_revenue DESC;

--==========================================================
-- Business Question 4
-- Which Restaurant location performs the best?
--==========================================================
SELECT
    restaurant_location,
    COUNT(*) AS total_orders,
    SUM(number_ordered) AS total_meals_sold,
    ROUND(SUM(sum_meal_ordered), 2) AS total_revenue,
    ROUND(AVG(rating), 2) AS average_rating
FROM restaurant_reviews
GROUP BY restaurant_location
ORDER BY total_revenue DESC;

--==========================================================
-- Business Question 5
-- How many 5 star reviews do we have?
--==========================================================
SELECT 
    COUNT(*) AS five_star_reviews
FROM restaurant_reviews
WHERE rating = 5;

--==========================================================
-- Business Question 6
-- How many 5 star delivery orders do we have?
--==========================================================
SELECT 
    COUNT(*) AS five_star_delivery_reviews
FROM restaurant_reviews
WHERE rating = 5 
AND delivery_type = 'Delivery';

SELECT *
FROM restaurant_reviews;