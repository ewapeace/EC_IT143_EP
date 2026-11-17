USE MoviesCommunity;
GO

/*
STEP 5.2: REFINE TABLE STRUCTURE

Purpose:
Create a structured destination table
with a primary key and constraints.
*/

DROP TABLE IF EXISTS dbo.tbl_movies_count_by_language;
GO

CREATE TABLE dbo.tbl_movies_count_by_language
(
    language_id INT IDENTITY(1,1) PRIMARY KEY,
    original_language VARCHAR(10) NOT NULL,
    total_movies INT NOT NULL
        CONSTRAINT DF_movies_total DEFAULT (0)
);
GO