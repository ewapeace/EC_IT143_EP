----------------------------------------------------------
---Q1: Business User Question – Marginal Complexity: 
---Which product has the highest standard cost?
---Author: ME
----------------------------------------------------------
 SELECT TOP 10
    Name AS ProductName,
    StandardCost
FROM Production.Product
ORDER BY StandardCost DESC;
---------------------------------------------------------------------------------------------------
---Q2: Business User Question – Marginal Complexity: What are our five 
---cheapest bicycle products?
--Author: ME
-----------------------------------------------------------------------------
 SELECT TOP 5
    Name AS ProductName,
    ListPrice
FROM Production.Product
WHERE Name LIKE '%Bike%'
ORDER BY ListPrice ASC;



---------------------------------------------------
-- Q4 Business User Question — Moderate Complexity
-- Which ten vendors have received the highest
-- total value in purchase orders, and what is
-- their credit rating?

--Author: Eliezer Josep Rivera
---------------------------------------------------

SELECT TOP 10
    v.Name AS VendorName,
    v.CreditRating,
    SUM(poh.TotalDue) AS TotalPurchaseOrderValue
FROM Purchasing.Vendor v
INNER JOIN Purchasing.PurchaseOrderHeader poh
    ON v.BusinessEntityID = poh.VendorID
GROUP BY
    v.Name,
    v.CreditRating
ORDER BY
    TotalPurchaseOrderValue DESC;

 ---------------------------------------------------
-- Q3 Business User Question — Moderate Complexity
-- Which five salespersons generated the
-- highest total sales amount last year,
-- and what territory are they assigned to?

--Author: Eliezer Josep Rivera
---------------------------------------------------

SELECT TOP 5
    p.FirstName + ' ' + p.LastName AS SalesPersonName,
    st.Name AS Territory,
    SUM(soh.TotalDue) AS TotalSalesAmount

FROM Sales.SalesOrderHeader soh

INNER JOIN Sales.SalesPerson sp
    ON soh.SalesPersonID = sp.BusinessEntityID

INNER JOIN Person.Person p
    ON sp.BusinessEntityID = p.BusinessEntityID

INNER JOIN Sales.SalesTerritory st
    ON sp.TerritoryID = st.TerritoryID
WHERE YEAR(soh.OrderDate) = YEAR(GETDATE()) - 1
GROUP BY p.FirstName,p.LastName,st.Name
ORDER BY
   TotalSalesAmount DESC;

  ---------------------------------------------------
-- Q5 Business User Question — Increased Complexity
-- Create a monthly 2013 touring bike report
-- showing product color, quantity ordered,
-- average list price, total sales revenue,
-- and estimated profit margin.

--Author: Darwin Abreu Orozco
---------------------------------------------------

SELECT
    DATENAME(MONTH, soh.OrderDate) AS SalesMonth,

    p.Color AS ProductColor,

    SUM(sod.OrderQty) AS QuantityOrdered,

    AVG(p.ListPrice) AS AverageListPrice,

    SUM(sod.LineTotal) AS TotalSalesRevenue,

    SUM(
        (sod.UnitPrice - p.StandardCost)
        * sod.OrderQty
    ) AS EstimatedProfitMargin

FROM Sales.SalesOrderHeader soh

INNER JOIN Sales.SalesOrderDetail sod
    ON soh.SalesOrderID = sod.SalesOrderID

INNER JOIN Production.Product p
    ON sod.ProductID = p.ProductID

WHERE
    p.Name LIKE '%Touring%'
    AND YEAR(soh.OrderDate) = 2013

GROUP BY
    MONTH(soh.OrderDate),
    DATENAME(MONTH, soh.OrderDate),
    p.Color

ORDER BY
    MONTH(soh.OrderDate),
    TotalSalesRevenue DESC;

    ---------------------------------------------------
-- Q6 Business User Question — Increased Complexity
-- Compare inventory quantities, product
-- categories, sales frequency, and total
-- units sold to identify slow-moving products.

--Author: Darwin Abreu Orozco
---------------------------------------------------

SELECT
    pc.Name AS ProductCategory,
    p.Name AS ProductName,
    SUM(pi.Quantity) AS InventoryQuantity,
    COUNT(DISTINCT soh.SalesOrderID) AS SalesFrequency,
    SUM(ISNULL(sod.OrderQty, 0)) AS TotalUnitsSold
FROM Production.Product p
INNER JOIN Production.ProductSubcategory ps
    ON p.ProductSubcategoryID = ps.ProductSubcategoryID

INNER JOIN Production.ProductCategory pc
    ON ps.ProductCategoryID = pc.ProductCategoryID

INNER JOIN Production.ProductInventory pi
    ON p.ProductID = pi.ProductID

LEFT JOIN Sales.SalesOrderDetail sod
    ON p.ProductID = sod.ProductID

LEFT JOIN Sales.SalesOrderHeader soh
    ON sod.SalesOrderID = soh.SalesOrderID

GROUP By pc.Name, p.Name
ORDER BY
    InventoryQuantity DESC, TotalUnitsSold ASC;

    ---------------------------------------------------
-- Q7 Metadata Question
-- Which AdventureWorks tables store
-- information about product pricing,
-- and what are the primary keys for
-- those tables?

--Author: Juvens Asifiwe
---------------------------------------------------

SELECT
    tc.TABLE_SCHEMA,
    tc.TABLE_NAME,
    kcu.COLUMN_NAME AS PrimaryKeyColumn

FROM INFORMATION_SCHEMA.TABLE_CONSTRAINTS tc

INNER JOIN INFORMATION_SCHEMA.KEY_COLUMN_USAGE kcu
    ON tc.CONSTRAINT_NAME = kcu.CONSTRAINT_NAME
    AND tc.TABLE_SCHEMA = kcu.TABLE_SCHEMA

WHERE
    tc.CONSTRAINT_TYPE = 'PRIMARY KEY'
    AND tc.TABLE_NAME IN
    (
        'Product', 'ProductListPriceHistory','ProductCostHistory',
        'SpecialOffer','SpecialOfferProduct'
    )
ORDER BY tc.TABLE_NAME;

---------------------------------------------------
-- Q8 Metadata Question
-- Identify where the relationship exists
-- between customers, their orders, and
-- the sales representatives handling
-- those orders.

--Author: Juvens Asifiwe
---------------------------------------------------

SELECT TABLE_SCHEMA, TABLE_NAME, COLUMN_NAME
FROM INFORMATION_SCHEMA.COLUMNS
WHERE
    TABLE_SCHEMA = 'Sales'
    AND COLUMN_NAME IN
    (
        'CustomerID',
        'SalesOrderID',
        'SalesPersonID'
    )
ORDER BY
    TABLE_NAME, COLUMN_NAME;



