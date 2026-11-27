/************************************************************************************************
Question 1: Which movies generated the highest total revenue? I would like to identify the movies 
with the highest revenue using the movie title, budget,and revenue information from the movies table. 
This will help us understand which movies performed
best financially.
Author : ME
***********************************************************************************/

SELECT TOP (10)
    movie_id,
    title,
    release_date,
    budget,
    revenue,
    revenue - budget AS estimated_profit
FROM dbo.movies
ORDER BY revenue DESC;

/***************************************************************************************************
Question 2: Which movies have the highest audience ratings?
I would like to identify the movies with the highest average audience ratings and
examine their vote counts. This will help us understand which movies received the most positive audience feedback.
Author : ME
******************************************************************************************************/
SELECT TOP (10)
    movie_id,
    title,
    original_language,
    vote_average,
    vote_count
FROM dbo.movies
ORDER BY
    vote_average DESC,
    vote_count DESC;

/***************************************************************************************************************
    Question 3: Which original languages have the highest number of movies, and what is their average audience rating?
I would like to see the number of movies produced in each original language alongside their average ratings
and total revenue. This will help us identify the languages with 
the highest movie production and audience performance.
Author : ME
******************************************************************************************************************/
SELECT
    original_language,
    COUNT(movie_id) AS total_movies,
    ROUND(AVG(vote_average), 2) AS average_rating,
    SUM(revenue) AS total_revenue
FROM dbo.movies
GROUP BY original_language
ORDER BY total_movies DESC;

/*************************************************************************************************
Question 4: Which movies have the longest running time?

I would like to identify the movies with the longest runtime using the movie title, release date,
and runtime information from the movies table. This will help us understand the distribution
of movie durations and identify the longest movies in the dataset.

Author: Another Student
***************************************************************************************************/

SELECT TOP (10)
    movie_id,
    title,
    release_date,
    runtime
FROM dbo.movies
WHERE runtime IS NOT NULL
ORDER BY runtime DESC;

