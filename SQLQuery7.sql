USE MoviesCommunity
GO
--- Q: How many movies are available in each original language?

---A: Let's SQL Server and find out...


TRUNCATE TABLE dbo.tbl_movies_count_by_language;

INSERT INTO dbo.tbl_movies_count_by_language

SELECT
    original_language,
    total_movies
FROM dbo.v_movies_count_by_language;
GO

-- Review result
SELECT *
FROM dbo.tbl_movies_count_by_language
ORDER BY total_movies DESC;