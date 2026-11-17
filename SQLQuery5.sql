
--- Q: How many movies are available in each original language?

---A: Let's SQL Server and find out...

SELECT
    vm.original_language,
    vm.total_movies
INTO dbo.tbl_movies_count_by_language
FROM dbo.v_movies_count_by_language AS vm;
GO

-- Check the newly created table
SELECT *
FROM dbo.tbl_movies_count_by_language;