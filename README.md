# Uber Eats | End-to-End Azure Data Engineering Project

## Project description
An end-to-end Azure data engineering practice project using synthetic, intentionally messy Uber Eats-style data from SQL, CSV files, and REST API-style JSON. The project is being implemented step by step, with Azure Data Factory, Azure SQL Database, Azure Data Lake Storage Gen2, Azure Databricks, Delta Lake, PySpark, and Power BI in scope. This README distinguishes recorded work from planned work and unresolved issues.

## 1. Requirement gathering and design
The recorded design sequence is:
1. Business requirements
2. Source identification
3. Source-to-table mapping
4. Table columns / schema
5. Load strategy

### Source mapping (provided design image)
| Source | Datasets |
|---|---|
| SQL DB | Customers, Restaurants, Orders, Order Items, Menu Items |
| CSV files | Drivers, Promotions, Zones |
| REST API | Payments, Deliveries, Ratings, Order Status |

**Source-design discrepancy to resolve:** An earlier image listed SQL Restaurants/Couriers/Customers and CSV `menu_items`; a later storage-design image places Customers/Restaurants/Menu Items under CSV as well as Customers/Restaurants under SQL. These are recorded as supplied, not silently reconciled.

### API fields (provided specification)
- `/payments`: `payment_id`, `order_id`, `payment_method`, `amount`, `payment_status`, `payment_timestamp`
- `/deliveries`: `delivery_id`, `order_id`, `driver_id`, `pickup_time`, `delivery_time`, `delivery_status`
- `/ratings`: `rating_id`, `order_id`, `customer_id`, `restaurant_id`, `rating`, `review`, `created_at`
- `/order-status`: `order_id`, `status`, `status_timestamp`

### Additional CSV specifications (provided image)
- `drivers.csv`: `driver_id`, `driver_name`, `phone`, `vehicle_type`, `city`, `join_date`, `status`
- `promotions.csv`: `promo_id`, `restaurant_id`, `promo_code`, `discount_type`, `discount_value`, `start_date`, `end_date`
- `zones.csv`: `zone_id`, `city`, `zone_name`, `latitude`, `longitude`

## 2. Recorded Bronze storage design
```text
bronze/
├── csv/
│   ├── customers/customers.csv
│   ├── restaurants/restaurants.csv
│   ├── drivers/drivers.csv
│   └── menu_items/menu_items.csv
├── sql/
│   ├── customers/
│   ├── restaurants/
│   ├── orders/
│   └── order_items/
└── api/
    ├── payments/
    ├── deliveries/
    ├── ratings/
    └── order_status/
```
The generated practice dataset additionally contains CSV `promotions` and `zones` directories from the later specification. The structure above reflects the storage-design image; it is not proof that every folder has been deployed to ADLS.

## 3. Synthetic source data prepared
A compressed synthetic raw dataset was generated with CSV files, SQL Server scripts, and API-style nested JSON. Data intentionally includes duplicates, blanks, inconsistent casing and date formats, invalid values, and mismatched keys for transformation practice. **All records are synthetic.** JSON files simulate API responses; they are not live API endpoints.

SQL scripts provided for:
| SQL Server table | Records in generated script |
|---|---:|
| `dbo.raw_customers` | 302 |
| `dbo.raw_restaurants` | 51 |
| `dbo.raw_orders` | 801 |
| `dbo.raw_order_items` | 1,602 |

The scripts create raw staging tables using `NVARCHAR(255)` columns and insert messy values. They can be executed in SSMS against the intended SQL database. Execution of all four scripts has not been independently confirmed.

## 4. Azure resources and connectivity
Names supplied during implementation:
- Azure SQL logical server: `ubereatssqlserver.database.windows.net`
- Azure SQL database: `uberEatsDB`
- Storage account: `ubereatsstrg`
- Entra database user: `ubereatadf1`

SSMS was used on a laptop; a screenshot showed a local SQL Server Express connection. Connecting SSMS to Azure SQL Database was discussed. A local SSMS installation is a client tool, not evidence that Azure SQL data is stored locally.

## 6. Intended processing path (not marked completed)
1. Extract SQL tables and ingest CSV/API-style data using appropriate connections.
2. Land source data in ADLS Gen2 Bronze.
3. Clean, type-cast, deduplicate, validate, and flatten JSON using Databricks/PySpark.
4. Write Delta Lake Silver and Gold datasets.
5. Build analytics and Power BI reporting.

These describe project scope, **not completed implementation steps**.

