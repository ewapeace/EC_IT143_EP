USE MoviesCommunity
GO
--- Q: How many movies are available in each original language?

---A: Let's SQL Server and find out...

SELECT
    original_language,
    COUNT(*) AS total_movies
FROM dbo.movies
GROUP BY original_language
ORDER BY total_movies DESC;