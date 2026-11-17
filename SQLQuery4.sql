USE MoviesCommunity;
GO

DROP VIEW IF EXISTS dbo.v_movies_count_by_language

CREATE VIEW dbo.v_movies_count_by_language
AS
/*********************************************************************************************
STEP 4: CREATE A VIEW

Name:v_movies_count_by_language

Purpose: Store the movie language aggregation query for future reuse.
*******************************************************************************************/



SELECT
    original_language,
    COUNT(*) AS total_movies
FROM dbo.movies
GROUP BY original_language;
GO
