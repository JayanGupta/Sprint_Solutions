-- ================================================================
-- Sprint 2: Swiggy Restaurant Analysis — SQL Queries Reference
-- ================================================================
-- Database: SQLite (swiggy.db)
-- Table: restaurants (61,425 rows)
-- ================================================================

-- =============================================
-- Q1: CREATE TABLE (DDL)
-- =============================================

DROP TABLE IF EXISTS restaurants;

CREATE TABLE restaurants (
    id           INTEGER PRIMARY KEY,
    name         TEXT NOT NULL,
    city         TEXT NOT NULL,
    rating       REAL,
    rating_count INTEGER,
    cuisine      TEXT,
    cost         INTEGER
);


-- =============================================
-- Q3: Filtering with WHERE, LIKE, IN
-- =============================================

-- Restaurants in Bangalore rated 4.5+
SELECT name, city, rating, cuisine, cost
FROM restaurants
WHERE city = 'Bangalore' AND rating >= 4.5
LIMIT 10;

-- Restaurants with 'Pizza' in the name
SELECT name, city, rating, cost
FROM restaurants
WHERE name LIKE '%Pizza%'
LIMIT 10;

-- Biryani restaurants in metro cities
SELECT name, city, rating, cost
FROM restaurants
WHERE city IN ('Bangalore', 'Delhi', 'Mumbai')
  AND cuisine = 'Biryani'
ORDER BY rating DESC
LIMIT 10;

-- Budget + good rating
SELECT name, city, cuisine, rating, cost
FROM restaurants
WHERE cost <= 200 AND rating >= 4.0
ORDER BY rating DESC
LIMIT 10;


-- =============================================
-- Q4: Aggregations with GROUP BY
-- =============================================

-- Restaurants per city (Top 15)
SELECT city,
       COUNT(*) AS total_restaurants
FROM restaurants
GROUP BY city
ORDER BY total_restaurants DESC
LIMIT 15;

-- Most popular cuisines
SELECT cuisine,
       COUNT(*)              AS restaurant_count,
       ROUND(AVG(rating), 2) AS avg_rating,
       ROUND(AVG(cost), 0)   AS avg_cost
FROM restaurants
WHERE cuisine IS NOT NULL
GROUP BY cuisine
ORDER BY restaurant_count DESC
LIMIT 15;

-- City-level summary
SELECT city,
       COUNT(*)              AS total_restaurants,
       ROUND(AVG(rating), 2) AS avg_rating,
       ROUND(AVG(cost), 0)   AS avg_cost,
       MIN(cost)             AS min_cost,
       MAX(cost)             AS max_cost
FROM restaurants
GROUP BY city
ORDER BY total_restaurants DESC
LIMIT 10;


-- =============================================
-- Q5: Filtering Groups with HAVING
-- =============================================

-- Cities with 500+ restaurants
SELECT city,
       COUNT(*) AS total_restaurants,
       ROUND(AVG(rating), 2) AS avg_rating
FROM restaurants
GROUP BY city
HAVING COUNT(*) > 500
ORDER BY total_restaurants DESC;

-- High-rated cuisines with significant presence
SELECT cuisine,
       COUNT(*)              AS restaurant_count,
       ROUND(AVG(rating), 2) AS avg_rating,
       ROUND(AVG(cost), 0)   AS avg_cost
FROM restaurants
WHERE cuisine IS NOT NULL
GROUP BY cuisine
HAVING AVG(rating) > 4.0 AND COUNT(*) >= 100
ORDER BY avg_rating DESC;

-- Premium cuisines
SELECT cuisine,
       COUNT(*)              AS restaurant_count,
       ROUND(AVG(cost), 0)   AS avg_cost,
       ROUND(AVG(rating), 2) AS avg_rating
FROM restaurants
WHERE cuisine IS NOT NULL
GROUP BY cuisine
HAVING AVG(cost) > 400 AND COUNT(*) >= 50
ORDER BY avg_cost DESC;


-- =============================================
-- Q6: Sorting & Top-N (ORDER BY, LIMIT)
-- =============================================

-- Top 10 highest-rated restaurants (500+ reviews)
SELECT name, city, cuisine, rating, rating_count, cost
FROM restaurants
WHERE rating_count >= 500
ORDER BY rating DESC, rating_count DESC
LIMIT 10;

-- Cheapest good restaurants
SELECT name, city, cuisine, rating, cost
FROM restaurants
WHERE rating >= 4.0
ORDER BY cost ASC
LIMIT 10;

-- Most expensive restaurants
SELECT name, city, cuisine, rating, cost
FROM restaurants
ORDER BY cost DESC
LIMIT 10;


-- =============================================
-- Q7: Window Functions (RANK, ROW_NUMBER)
-- =============================================

-- Top 3 restaurants per city (by rating)
SELECT *
FROM (
    SELECT name,
           city,
           cuisine,
           rating,
           cost,
           RANK() OVER (PARTITION BY city ORDER BY rating DESC) AS city_rank
    FROM restaurants
    WHERE rating_count >= 100
)
WHERE city_rank <= 3
  AND city IN ('Bangalore', 'Delhi', 'Mumbai', 'Hyderabad', 'Chennai')
ORDER BY city, city_rank;

-- Best restaurant per cuisine
SELECT *
FROM (
    SELECT name,
           city,
           cuisine,
           rating,
           cost,
           ROW_NUMBER() OVER (PARTITION BY cuisine ORDER BY rating DESC, rating_count DESC) AS cuisine_rank
    FROM restaurants
    WHERE cuisine IS NOT NULL AND rating_count >= 100
)
WHERE cuisine_rank = 1
ORDER BY rating DESC
LIMIT 15;


-- =============================================
-- Q8: Export Query (City Summary Report)
-- =============================================

SELECT city,
       COUNT(*)              AS total_restaurants,
       ROUND(AVG(rating), 2) AS avg_rating,
       ROUND(AVG(cost), 0)   AS avg_cost,
       MAX(cost)             AS max_cost
FROM restaurants
GROUP BY city
HAVING COUNT(*) >= 50
ORDER BY total_restaurants DESC;
