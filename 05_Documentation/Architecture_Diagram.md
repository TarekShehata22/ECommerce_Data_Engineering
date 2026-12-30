
# E-Commerce Data Engineering Architecture

## 1. End-to-End Data Pipeline

```mermaid
flowchart TD
    A["SQL Server<br/>Source Database"] --> B["Python ETL<br/>Pandas + SQLAlchemy"]
    B --> C["Snowflake Data Warehouse"]

    C --> D["RAW Layer"]
    D --> E["STAGING Layer"]
    E --> F["ANALYTICS Layer"]

    F --> G["Power BI Dashboard"]

    A --> H["PySpark Processing"]
    H --> I["Data Cleaning & Transformations"]
    I --> J["Data Quality & Aggregations"]
    J --> K["Parquet Output"]

    style A fill:#4472C4,color:#fff
    style C fill:#29A3A3,color:#fff
    style G fill:#E8B931,color:#000
    style K fill:#70AD47,color:#fff
```

## 2. Data Warehouse Architecture

```mermaid
flowchart TD
    A["RAW Layer"] --> B["STAGING Layer"]
    B --> C["ANALYTICS Layer"]

    C --> D["DIM_CUSTOMERS"]
    C --> E["DIM_PRODUCTS"]
    C --> F["DIM_DATE"]
    C --> G["FACT_SALES"]

    D --> G
    E --> G
    F --> G
```
