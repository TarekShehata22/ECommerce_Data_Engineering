
-- =====================================================
-- FILE: 15_ADVANCED_SQL_ANALYTICS
-- LESSON 1: WINDOW FUNCTIONS
-- =====================================================

USE ROLE ACCOUNTADMIN;


-- 1. CALCULATE SALES BY PRODUCT

WITH PRODUCT_SALES AS (

    SELECT
        p.ProductName,
        SUM(f.SalesAmount) AS TotalSales

    FROM ECOMMERCE_DW.ANALYTICS.FACT_SALES f

    JOIN ECOMMERCE_DW.ANALYTICS.DIM_PRODUCTS p
        ON f.ProductKey = p.ProductKey

    GROUP BY p.ProductName

)


-- 2. RANK PRODUCTS

SELECT
    ProductName,
    TotalSales,

    RANK() OVER (
        ORDER BY TotalSales DESC
    ) AS SalesRank,

    DENSE_RANK() OVER (
        ORDER BY TotalSales DESC
    ) AS DenseSalesRank

FROM PRODUCT_SALES

ORDER BY TotalSales DESC;

-- =====================================================
-- LESSON 2: ROW_NUMBER
-- =====================================================

WITH PRODUCT_SALES AS (

    SELECT
        p.ProductName,
        SUM(f.SalesAmount) AS TotalSales

    FROM ECOMMERCE_DW.ANALYTICS.FACT_SALES f

    JOIN ECOMMERCE_DW.ANALYTICS.DIM_PRODUCTS p
        ON f.ProductKey = p.ProductKey

    GROUP BY p.ProductName

)

SELECT
    ProductName,
    TotalSales,

    ROW_NUMBER() OVER (
        ORDER BY TotalSales DESC
    ) AS RowNum

FROM PRODUCT_SALES

ORDER BY TotalSales DESC;


-- =====================================================
-- LESSON 3: PARTITION BY
-- Rank products inside each category
-- =====================================================

WITH PRODUCT_SALES AS (

    SELECT
        p.ProductName,
        p.Category,
        SUM(f.SalesAmount) AS TotalSales

    FROM ECOMMERCE_DW.ANALYTICS.FACT_SALES f

    JOIN ECOMMERCE_DW.ANALYTICS.DIM_PRODUCTS p
        ON f.ProductKey = p.ProductKey

    GROUP BY
        p.ProductName,
        p.Category

)

SELECT
    ProductName,
    Category,
    TotalSales,

    RANK() OVER (
        PARTITION BY Category
        ORDER BY TotalSales DESC
    ) AS CategoryRank

FROM PRODUCT_SALES

ORDER BY
    Category,
    CategoryRank;



-- =====================================================
-- LESSON 4: TOP PRODUCT PER CATEGORY
-- =====================================================

WITH PRODUCT_SALES AS (

    SELECT
        p.ProductName,
        p.Category,
        SUM(f.SalesAmount) AS TotalSales

    FROM ECOMMERCE_DW.ANALYTICS.FACT_SALES f

    JOIN ECOMMERCE_DW.ANALYTICS.DIM_PRODUCTS p
        ON f.ProductKey = p.ProductKey

    GROUP BY
        p.ProductName,
        p.Category

),

RANKED_PRODUCTS AS (

    SELECT
        ProductName,
        Category,
        TotalSales,

        ROW_NUMBER() OVER (
            PARTITION BY Category
            ORDER BY TotalSales DESC
        ) AS RowNum

    FROM PRODUCT_SALES

)

SELECT
    ProductName,
    Category,
    TotalSales

FROM RANKED_PRODUCTS

WHERE RowNum = 1

ORDER BY Category;

-- =====================================================
-- LESSON 5: CASE WHEN
-- Classify Orders Based on Their Value
-- =====================================================

WITH ORDER_TOTALS AS (

    SELECT
        OrderID,
        SUM(SalesAmount) AS OrderTotal

    FROM ECOMMERCE_DW.ANALYTICS.FACT_SALES

    GROUP BY OrderID

)

SELECT
    OrderID,
    OrderTotal,

    CASE
        WHEN OrderTotal >= 20000 THEN 'High Value'
        WHEN OrderTotal >= 5000 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS OrderCategory

FROM ORDER_TOTALS

ORDER BY OrderTotal DESC;



-- =====================================================
-- LESSON 6: ADVANCED CUSTOMER ANALYTICS
-- =====================================================

WITH CUSTOMER_SALES AS (

    SELECT
        f.CustomerKey,
        SUM(f.SalesAmount) AS TotalSales,
        COUNT(DISTINCT f.OrderID) AS TotalOrders

    FROM ECOMMERCE_DW.ANALYTICS.FACT_SALES f

    GROUP BY f.CustomerKey

),

RANKED_CUSTOMERS AS (

    SELECT
        CustomerKey,
        TotalSales,
        TotalOrders,

        RANK() OVER (
            ORDER BY TotalSales DESC
        ) AS CustomerRank

    FROM CUSTOMER_SALES

)

SELECT
    c.FirstName || ' ' || c.LastName AS CustomerName,
    r.TotalSales,
    r.TotalOrders,
    r.CustomerRank,

    CASE
        WHEN r.TotalSales >= 20000 THEN 'VIP'
        WHEN r.TotalSales >= 5000 THEN 'Regular'
        ELSE 'Low Value'
    END AS CustomerSegment

FROM RANKED_CUSTOMERS r

JOIN ECOMMERCE_DW.ANALYTICS.DIM_CUSTOMERS c
    ON r.CustomerKey = c.CustomerKey

ORDER BY r.CustomerRank;



-- =====================================================
-- LESSON 7: INCLUDE CUSTOMERS WITHOUT SALES
-- =====================================================

WITH CUSTOMER_SALES AS (

    SELECT
        f.CustomerKey,
        SUM(f.SalesAmount) AS TotalSales,
        COUNT(DISTINCT f.OrderID) AS TotalOrders

    FROM ECOMMERCE_DW.ANALYTICS.FACT_SALES f

    GROUP BY f.CustomerKey

),

CUSTOMER_ANALYTICS AS (

    SELECT
        c.CustomerKey,
        c.FirstName || ' ' || c.LastName AS CustomerName,

        COALESCE(s.TotalSales, 0) AS TotalSales,
        COALESCE(s.TotalOrders, 0) AS TotalOrders

    FROM ECOMMERCE_DW.ANALYTICS.DIM_CUSTOMERS c

    LEFT JOIN CUSTOMER_SALES s
        ON c.CustomerKey = s.CustomerKey

)

SELECT
    CustomerName,
    TotalSales,
    TotalOrders,

    RANK() OVER (
        ORDER BY TotalSales DESC
    ) AS CustomerRank,

    CASE
        WHEN TotalSales >= 20000 THEN 'VIP'
        WHEN TotalSales >= 5000 THEN 'Regular'
        WHEN TotalSales > 0 THEN 'Low Value'
        ELSE 'No Purchases'
    END AS CustomerSegment

FROM CUSTOMER_ANALYTICS

ORDER BY CustomerRank;
