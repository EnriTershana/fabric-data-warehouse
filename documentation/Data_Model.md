# Global Superstore – Data Model

## 1. Overview

The Global Superstore Warehouse uses a Star Schema to organize sales data for efficient querying and business analysis.

The model consists of one central fact table connected to four dimension tables.

## 2. Fact Table

### FactSales

Stores individual sales transaction lines and their associated measures and dimension keys.

| Column | Description |
|---|---|
| sales_key | Surrogate primary key |
| row_id | Original sales line identifier |
| order_id | Order identifier |
| date_key | Reference to DimDate |
| customer_key | Reference to DimCustomer |
| product_key | Reference to DimProduct |
| location_key | Reference to DimLocation |
| ship_date | Shipping date |
| ship_mode | Shipping method |
| order_priority | Order priority |
| sales | Sales amount |
| quantity | Units sold |
| discount | Applied discount |
| profit | Profit amount |
| shipping_cost | Shipping cost |

**Total rows:** 51,290

## 3. Dimension Tables

### DimCustomer

Stores customer information.

| Column | Description |
|---|---|
| customer_key | Surrogate primary key |
| customer_id | Original customer identifier |
| customer_name | Customer name |
| segment | Customer segment |

**Total rows:** 1,590

### DimProduct

Stores product information.

| Column | Description |
|---|---|
| product_key | Surrogate primary key |
| product_id | Original product identifier |
| product_name | Product name |
| category | Product category |
| sub_category | Product subcategory |

**Total rows:** 10,768

### DimLocation

Stores geographic and market information.

| Column | Description |
|---|---|
| location_key | Surrogate primary key |
| country | Country |
| state | State |
| city | City |
| market | Market |
| region | Region |

**Total rows:** 3,819

### DimDate

Stores calendar attributes for order dates.

| Column | Description |
|---|---|
| date_key | Surrogate primary key |
| full_date | Complete calendar date |
| year | Calendar year |
| month | Month number |
| month_name | Month name |
| day | Day of month |

**Total rows:** 1,461

## 4. Relationships

The fact table connects to each dimension through its surrogate key.

| Dimension | Relationship |
|---|---|
| DimCustomer | DimCustomer.customer_key → FactSales.customer_key |
| DimProduct | DimProduct.product_key → FactSales.product_key |
| DimLocation | DimLocation.location_key → FactSales.location_key |
| DimDate | DimDate.date_key → FactSales.date_key |

Each relationship is one-to-many, from the dimension table to FactSales.

## 5. Design Notes

- Surrogate keys are generated using `ROW_NUMBER()`.
- Natural identifiers are retained in dimension tables.
- FactSales stores measures rather than repeating descriptive dimension attributes.
- DimProduct uses one record per combination of product ID and product name, because some IDs are shared by different products.
- DimDate contains every calendar day from the first to the last order date.