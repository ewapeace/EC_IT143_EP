
USE MoviesCommunity
GO
--- Q: How many movies are available in each original language?

---A: Let's SQL Server and find out...

EXEC dbo.usp_movies_count_by_language;

GO
SELECT *
FROM dbo.tbl_movies_count_by_language
ORDER BY total_movies DESC;
