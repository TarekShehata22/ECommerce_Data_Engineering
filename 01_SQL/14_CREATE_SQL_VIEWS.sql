
-- =====================================================
-- FILE: 16_CREATE_SQL_VIEWS
-- VIEW 1: SALES OVERVIEW
-- =====================================================

USE ROLE ACCOUNTADMIN;

CREATE OR REPLACE VIEW
ECOMMERCE_DW.ANALYTICS.VW_SALES_OVERVIEW AS

SELECT
    f.OrderID,
    f.OrderItemID,
    d.FULLDATE AS OrderDate,
    c.FirstName || ' ' || c.LastName AS CustomerName,
    c.Country,
    p.ProductName,
    p.Category,
    f.OrderStatus,
    f.Quantity,
    f.UnitPrice,
    f.SalesAmount

FROM ECOMMERCE_DW.ANALYTICS.FACT_SALES f

JOIN ECOMMERCE_DW.ANALYTICS.DIM_CUSTOMERS c
    ON f.CustomerKey = c.CustomerKey

JOIN ECOMMERCE_DW.ANALYTICS.DIM_PRODUCTS p
    ON f.ProductKey = p.ProductKey

JOIN ECOMMERCE_DW.ANALYTICS.DIM_DATE d
    ON f.DateKey = d.DateKey;



-- =====================================================
-- VIEW 2: PRODUCT PERFORMANCE
-- =====================================================

CREATE OR REPLACE VIEW
ECOMMERCE_DW.ANALYTICS.VW_PRODUCT_PERFORMANCE AS

SELECT
    p.ProductKey,
    p.ProductName,
    p.Category,

    SUM(f.Quantity) AS TotalQuantitySold,

    SUM(f.SalesAmount) AS TotalSales,

    COUNT(DISTINCT f.OrderID) AS TotalOrders

FROM ECOMMERCE_DW.ANALYTICS.FACT_SALES f

JOIN ECOMMERCE_DW.ANALYTICS.DIM_PRODUCTS p
    ON f.ProductKey = p.ProductKey

GROUP BY
    p.ProductKey,
    p.ProductName,
    p.Category;



-- =====================================================
-- VIEW 3: CUSTOMER ANALYTICS
-- =====================================================

CREATE OR REPLACE VIEW
ECOMMERCE_DW.ANALYTICS.VW_CUSTOMER_ANALYTICS AS

WITH CUSTOMER_SALES AS (

    SELECT
        CustomerKey,
        SUM(SalesAmount) AS TotalSales,
        COUNT(DISTINCT OrderID) AS TotalOrders

    FROM ECOMMERCE_DW.ANALYTICS.FACT_SALES

    GROUP BY CustomerKey

),

CUSTOMER_DETAILS AS (

    SELECT
        c.CustomerKey,
        c.CustomerID,
        c.FirstName || ' ' || c.LastName AS CustomerName,
        c.City,
        c.Country,

        COALESCE(s.TotalSales, 0) AS TotalSales,
        COALESCE(s.TotalOrders, 0) AS TotalOrders,

        COALESCE(
            s.TotalSales / NULLIF(s.TotalOrders, 0),
            0
        ) AS AverageOrderValue

    FROM ECOMMERCE_DW.ANALYTICS.DIM_CUSTOMERS c

    LEFT JOIN CUSTOMER_SALES s
        ON c.CustomerKey = s.CustomerKey

)

SELECT
    CustomerKey,
    CustomerID,
    CustomerName,
    City,
    Country,
    TotalSales,
    TotalOrders,
    AverageOrderValue,

    RANK() OVER (
        ORDER BY TotalSales DESC
    ) AS CustomerRank,

    CASE
        WHEN TotalSales >= 20000 THEN 'VIP'
        WHEN TotalSales >= 5000 THEN 'Regular'
        WHEN TotalSales > 0 THEN 'Low Value'
        ELSE 'No Purchases'
    END AS CustomerSegment

FROM CUSTOMER_DETAILS;



-- =====================================================
-- FINAL VALIDATION: ALL SQL VIEWS
-- =====================================================

-- 1. SALES OVERVIEW
SELECT
    'VW_SALES_OVERVIEW' AS VIEW_NAME,
    COUNT(*) AS TOTAL_ROWS,
    SUM(SalesAmount) AS TOTAL_SALES
FROM ECOMMERCE_DW.ANALYTICS.VW_SALES_OVERVIEW

UNION ALL

-- 2. PRODUCT PERFORMANCE
SELECT
    'VW_PRODUCT_PERFORMANCE',
    COUNT(*),
    SUM(TotalSales)
FROM ECOMMERCE_DW.ANALYTICS.VW_PRODUCT_PERFORMANCE

UNION ALL

-- 3. CUSTOMER ANALYTICS
SELECT
    'VW_CUSTOMER_ANALYTICS',
    COUNT(*),
    SUM(TotalSales)
FROM ECOMMERCE_DW.ANALYTICS.VW_CUSTOMER_ANALYTICS;
