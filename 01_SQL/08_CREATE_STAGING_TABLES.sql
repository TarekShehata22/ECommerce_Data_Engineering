CREATE TABLE ECOMMERCE_DW.STAGING.STG_CUSTOMERS AS

SELECT
    CustomerID,
    TRIM(FirstName) AS FirstName,
    TRIM(LastName) AS LastName,
    LOWER(TRIM(Email)) AS Email,
    INITCAP(TRIM(City)) AS City,
    INITCAP(TRIM(Country)) AS Country,
    RegistrationDate

FROM ECOMMERCE_DW.RAW.CUSTOMERS;

SELECT *
FROM ECOMMERCE_DW.STAGING.STG_CUSTOMERS
ORDER BY CustomerID;


SELECT
    COUNT(*) AS TOTAL_ROWS,
    COUNT(DISTINCT CustomerID) AS UNIQUE_CUSTOMERS,
    COUNT(*) - COUNT(DISTINCT CustomerID) AS DUPLICATES
FROM ECOMMERCE_DW.STAGING.STG_CUSTOMERS;

-- ==========================================
-- 2. CREATE STG_PRODUCTS
-- ==========================================

CREATE TABLE ECOMMERCE_DW.STAGING.STG_PRODUCTS AS

SELECT
    ProductID,
    TRIM(ProductName) AS ProductName,
    INITCAP(TRIM(Category)) AS Category,
    UnitPrice,
    StockQuantity

FROM ECOMMERCE_DW.RAW.PRODUCTS;


-- ==========================================
-- 3. PREVIEW STG_PRODUCTS
-- ==========================================

SELECT *
FROM ECOMMERCE_DW.STAGING.STG_PRODUCTS
ORDER BY ProductID;


-- ==========================================
-- 4. VALIDATE STG_PRODUCTS
-- ==========================================

SELECT
    COUNT(*) AS TOTAL_ROWS,
    COUNT(DISTINCT ProductID) AS UNIQUE_PRODUCTS,
    COUNT(*) - COUNT(DISTINCT ProductID) AS DUPLICATES
FROM ECOMMERCE_DW.STAGING.STG_PRODUCTS;

-- ==========================================
-- 5. CREATE STG_ORDERS
-- ==========================================

CREATE TABLE ECOMMERCE_DW.STAGING.STG_ORDERS AS

SELECT
    OrderID,
    CustomerID,
    OrderDate,
    TRIM(OrderStatus) AS OrderStatus

FROM ECOMMERCE_DW.RAW.ORDERS;


-- ==========================================
-- 6. PREVIEW STG_ORDERS
-- ==========================================

SELECT *
FROM ECOMMERCE_DW.STAGING.STG_ORDERS
ORDER BY OrderID;


-- ==========================================
-- 7. VALIDATE STG_ORDERS
-- ==========================================

SELECT
    COUNT(*) AS TOTAL_ROWS,
    COUNT(DISTINCT OrderID) AS UNIQUE_ORDERS,
    COUNT(*) - COUNT(DISTINCT OrderID) AS DUPLICATES,
    COUNT(OrderDate) AS VALID_DATES
FROM ECOMMERCE_DW.STAGING.STG_ORDERS;

-- ==========================================
-- 8. CREATE STG_ORDER_ITEMS
-- ==========================================

CREATE TABLE ECOMMERCE_DW.STAGING.STG_ORDER_ITEMS AS

SELECT
    OrderItemID,
    OrderID,
    ProductID,
    Quantity,
    UnitPrice

FROM ECOMMERCE_DW.RAW.ORDERITEMS;


-- ==========================================
-- 9. PREVIEW STG_ORDER_ITEMS
-- ==========================================

SELECT *
FROM ECOMMERCE_DW.STAGING.STG_ORDER_ITEMS
ORDER BY OrderItemID;


-- ==========================================
-- 10. VALIDATE STG_ORDER_ITEMS
-- ==========================================

SELECT
    COUNT(*) AS TOTAL_ROWS,
    COUNT(DISTINCT OrderItemID) AS UNIQUE_ITEMS,
    COUNT(*) - COUNT(DISTINCT OrderItemID) AS DUPLICATES
FROM ECOMMERCE_DW.STAGING.STG_ORDER_ITEMS;

-- ==========================================
-- 11. VALIDATE ALL STAGING TABLES
-- ==========================================

SELECT
    'CUSTOMERS' AS TABLE_NAME,
    COUNT(*) AS TOTAL_ROWS,
    COUNT(DISTINCT CustomerID) AS UNIQUE_KEYS
FROM ECOMMERCE_DW.STAGING.STG_CUSTOMERS

UNION ALL

SELECT
    'PRODUCTS',
    COUNT(*),
    COUNT(DISTINCT ProductID)
FROM ECOMMERCE_DW.STAGING.STG_PRODUCTS

UNION ALL

SELECT
    'ORDERS',
    COUNT(*),
    COUNT(DISTINCT OrderID)
FROM ECOMMERCE_DW.STAGING.STG_ORDERS

UNION ALL

SELECT
    'ORDER_ITEMS',
    COUNT(*),
    COUNT(DISTINCT OrderItemID)
FROM ECOMMERCE_DW.STAGING.STG_ORDER_ITEMS;