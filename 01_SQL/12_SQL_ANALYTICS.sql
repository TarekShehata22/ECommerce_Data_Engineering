
-- =====================================================
-- PROJECT: E-COMMERCE DATA WAREHOUSE
-- FILE: 14_SQL_ANALYTICS
-- PURPOSE: BUSINESS ANALYTICS
-- =====================================================

USE ROLE ACCOUNTADMIN;

-- 1. OVERALL BUSINESS ANALYTICS

WITH ORDER_TOTALS AS (

    SELECT
        OrderID,
        SUM(SalesAmount) AS OrderRevenue
    FROM ECOMMERCE_DW.ANALYTICS.FACT_SALES
    GROUP BY OrderID

),

ANALYTICS_RESULTS AS (

    -- TOTAL REVENUE

    SELECT
        '01 - OVERALL' AS ANALYSIS,
        'Total Revenue' AS DIMENSION,
        SUM(SalesAmount) AS METRIC_VALUE
    FROM ECOMMERCE_DW.ANALYTICS.FACT_SALES

    UNION ALL

    -- TOTAL ORDERS

    SELECT
        '01 - OVERALL',
        'Total Orders',
        COUNT(DISTINCT OrderID)
    FROM ECOMMERCE_DW.ANALYTICS.FACT_SALES

    UNION ALL

    -- TOTAL ORDER ITEMS

    SELECT
        '01 - OVERALL',
        'Total Order Items',
        COUNT(*)
    FROM ECOMMERCE_DW.ANALYTICS.FACT_SALES

    UNION ALL

    -- AVERAGE ORDER VALUE

    SELECT
        '01 - OVERALL',
        'Average Order Value',
        AVG(OrderRevenue)
    FROM ORDER_TOTALS

    UNION ALL

    -- SALES BY PRODUCT

    SELECT
        '02 - PRODUCT ANALYSIS',
        p.ProductName,
        SUM(f.SalesAmount)
    FROM ECOMMERCE_DW.ANALYTICS.FACT_SALES f
    JOIN ECOMMERCE_DW.ANALYTICS.DIM_PRODUCTS p
        ON f.ProductKey = p.ProductKey
    GROUP BY p.ProductName

    UNION ALL

    -- SALES BY CATEGORY

    SELECT
        '03 - CATEGORY ANALYSIS',
        p.Category,
        SUM(f.SalesAmount)
    FROM ECOMMERCE_DW.ANALYTICS.FACT_SALES f
    JOIN ECOMMERCE_DW.ANALYTICS.DIM_PRODUCTS p
        ON f.ProductKey = p.ProductKey
    GROUP BY p.Category

    UNION ALL

    -- SALES BY CUSTOMER

    SELECT
        '04 - CUSTOMER ANALYSIS',
        c.FirstName || ' ' || c.LastName,
        SUM(f.SalesAmount)
    FROM ECOMMERCE_DW.ANALYTICS.FACT_SALES f
    JOIN ECOMMERCE_DW.ANALYTICS.DIM_CUSTOMERS c
        ON f.CustomerKey = c.CustomerKey
    GROUP BY c.FirstName, c.LastName

    UNION ALL

    -- SALES BY COUNTRY

    SELECT
        '05 - GEOGRAPHICAL ANALYSIS',
        c.Country,
        SUM(f.SalesAmount)
    FROM ECOMMERCE_DW.ANALYTICS.FACT_SALES f
    JOIN ECOMMERCE_DW.ANALYTICS.DIM_CUSTOMERS c
        ON f.CustomerKey = c.CustomerKey
    GROUP BY c.Country

    UNION ALL

    -- SALES BY MONTH

    SELECT
        '06 - TIME ANALYSIS',
        TO_VARCHAR(d.Year) || '-' || LPAD(TO_VARCHAR(d.Month), 2, '0'),
        SUM(f.SalesAmount)
    FROM ECOMMERCE_DW.ANALYTICS.FACT_SALES f
    JOIN ECOMMERCE_DW.ANALYTICS.DIM_DATE d
        ON f.DateKey = d.DateKey
    GROUP BY d.Year, d.Month

    UNION ALL

    -- ORDERS BY STATUS

    SELECT
        '07 - ORDER STATUS',
        f.OrderStatus,
        COUNT(DISTINCT f.OrderID)
    FROM ECOMMERCE_DW.ANALYTICS.FACT_SALES f
    GROUP BY f.OrderStatus
)

SELECT
    ANALYSIS,
    DIMENSION,
    ROUND(METRIC_VALUE, 2) AS METRIC_VALUE
FROM ANALYTICS_RESULTS
ORDER BY ANALYSIS, METRIC_VALUE DESC;
