USE MoviesCommunity;
GO

CREATE PROCEDURE dbo.usp_movies_count_by_language
AS
/********************************************************************************************************************************
NAME: dbo.usp_movies_count_by_language
PURPOSE:: movies_count_by_language user procedure


Note:
This script exists to help me learnstep 7 of 8 in the anser focused Approach fo T-SQL Data Manipulation
***********************************************************************************************************************/


BEGIN

    SET NOCOUNT ON;
    ---1) Reload data
    TRUNCATE TABLE dbo.tbl_movies_count_by_language;

    INSERT INTO dbo.tbl_movies_count_by_language
    SELECT
        original_language,
        total_movies
    FROM dbo.v_movies_count_by_language;

    ---2) Review resultS
    SELECT *
    FROM dbo.tbl_movies_count_by_language
  END;
GO