
/*Q1 Business User question—Marginal complexity:
Which products are currently available for sale, and what are their prices?
Author: Me */
SELECT
    ProductID,
    Name AS ProductName,
    ProductNumber,
    ListPrice
FROM Production.Product
WHERE ListPrice > 0
    AND SellStartDate <= GETDATE()
    AND (SellEndDate IS NULL OR SellEndDate > GETDATE())
ORDER BY ListPrice DESC;


/*Q2 Business User question—Marginal complexity:
Which customers have placed orders, and what are their names and account numbers?
Author: Me */
SELECT DISTINCT
    c.CustomerID,
    c.AccountNumber,
    COALESCE(
        CONCAT(p.FirstName, ' ', p.LastName),
        s.Name
    ) AS CustomerName
FROM Sales.Customer AS c
INNER JOIN Sales.SalesOrderHeader AS soh
    ON c.CustomerID = soh.CustomerID
LEFT JOIN Person.Person AS p
    ON c.PersonID = p.BusinessEntityID
LEFT JOIN Sales.Store AS s
    ON c.StoreID = s.BusinessEntityID
ORDER BY CustomerName;

/*Q3 Business User question—Moderate complexity:
Author: Joy Ngozi Michael
I want to know our best sellers. Which five products have the highest total quantity ordered, and what 
are their product names? */
SELECT TOP 5
    p.ProductID,
    p.Name AS ProductName,
    SUM(sod.OrderQty) AS TotalQuantityOrdered
FROM Production.Product AS p
INNER JOIN Sales.SalesOrderDetail AS sod
    ON p.ProductID = sod.ProductID
GROUP BY
    p.ProductID,
    p.Name
ORDER BY TotalQuantityOrdered DESC;


/*Q4 Business User question  Moderate complexity: We organize our catalog into subcategories. Which subcategory contains 
the most products? Please give me its name and the number of products.
Author: Stone Ayokunle Eseyin*/
SELECT TOP 1
    psc.ProductSubcategoryID,
    psc.Name AS SubcategoryName,
    COUNT(p.ProductID) AS TotalProducts
FROM Production.ProductSubcategory AS psc
INNER JOIN Production.Product AS p
    ON psc.ProductSubcategoryID = p.ProductSubcategoryID
GROUP BY
    psc.ProductSubcategoryID,
    psc.Name
ORDER BY TotalProducts DESC;



/*Author:Ronald Mutsikwi
Q5 Business User question—Increased complexity: Our inventory management team noticed potential stock 
bottlenecks in our main warehouses. We want to identify where our highest-value finished goods are 
stored. Can you list the top five product names, their storage locations, and total shelf quantities for
items with a list price over $1,000? */
WITH ProductInventoryTotals AS
(
    SELECT
        p.ProductID,
        p.Name AS ProductName,
        SUM(pi.Quantity) AS TotalInventory
    FROM Production.Product AS p
    INNER JOIN Production.ProductInventory AS pi
        ON p.ProductID = pi.ProductID
    WHERE p.FinishedGoodsFlag = 1
        AND p.ListPrice > 1000
    GROUP BY
        p.ProductID,
        p.Name
),
TopFiveProducts AS
(
    SELECT TOP 5 *
    FROM ProductInventoryTotals
    ORDER BY TotalInventory DESC
)
SELECT
    t.ProductName,
    l.Name AS StorageLocation,
    SUM(pi.Quantity) AS ShelfQuantity
FROM TopFiveProducts AS t
INNER JOIN Production.ProductInventory AS pi
    ON t.ProductID = pi.ProductID
INNER JOIN Production.Location AS l
    ON pi.LocationID = l.LocationID
GROUP BY
    t.ProductName,
    l.Name,
    t.TotalInventory
ORDER BY
    t.TotalInventory DESC,
    ShelfQuantity DESC;

/*Author:Destiny Arebojie
Q6 Business User Question—Increased Complexity:
Our executive team wants to understand regional performance trends. Compare bicycle sales across sales territories during 2012 and 2013. Show total quantity sold, total revenue, and average order value for each territory so we can identify the strongest markets.
Daniel Onafadeji*/
SELECT
    st.Name AS TerritoryName,
    YEAR(soh.OrderDate) AS SalesYear,
    SUM(sod.OrderQty) AS TotalQuantitySold,
    SUM(sod.LineTotal) AS TotalRevenue,
    CAST(
        SUM(sod.LineTotal) /
        NULLIF(COUNT(DISTINCT soh.SalesOrderID), 0)
        AS DECIMAL(18, 2)
    ) AS AverageOrderValue
FROM Sales.SalesOrderHeader AS soh
INNER JOIN Sales.SalesOrderDetail AS sod
    ON soh.SalesOrderID = sod.SalesOrderID
INNER JOIN Production.Product AS p
    ON sod.ProductID = p.ProductID
INNER JOIN Production.ProductSubcategory AS psc
    ON p.ProductSubcategoryID = psc.ProductSubcategoryID
INNER JOIN Production.ProductCategory AS pc
    ON psc.ProductCategoryID = pc.ProductCategoryID
INNER JOIN Sales.SalesTerritory AS st
    ON soh.TerritoryID = st.TerritoryID
WHERE pc.Name = 'Bikes'
    AND soh.OrderDate >= '20120101'
    AND soh.OrderDate < '20140101'
GROUP BY
    st.Name,
    YEAR(soh.OrderDate)
ORDER BY
    SalesYear,
    TotalRevenue DESC;

/*Q7 Metadata question—Can you identify all tables in the AdventureWorks database that belong 
to the Production schema using the INFORMATION_SCHEMA.TABLES view?*/
SELECT
    TABLE_SCHEMA,
    TABLE_NAME,
    TABLE_TYPE
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_SCHEMA = 'Production'
    AND TABLE_TYPE = 'BASE TABLE'
ORDER BY TABLE_NAME;

/*Author:Landry Bizimana
Q8 Metadata Question
What columns exist in the Production.Product table?*/
SELECT
    COLUMN_NAME,
    DATA_TYPE,
    CHARACTER_MAXIMUM_LENGTH,
    IS_NULLABLE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'Production'
    AND TABLE_NAME = 'Product'
ORDER BY ORDINAL_POSITION;
