# Global Superstore – Microsoft Fabric Data Warehouse

An end-to-end data warehousing project built with **Microsoft Fabric**, using Dataflow Gen2, Fabric Warehouse, SQL, Star Schema modeling, Direct Lake, and Data Pipelines.

The project transforms raw Global Superstore sales data into a structured data warehouse and uses SQL to validate the data and analyze business performance.

## Project Architecture

```text
Raw_Orders.csv
      |
      v
Dataflow Gen2
      |
      v
dbo.stg_RawOrders
      |
      v
Fabric Warehouse
      |
      +---- DimCustomer
      +---- DimProduct
      +---- DimLocation
      +---- DimDate
      |
      v
   FactSales
      |
      v
Direct Lake Semantic Model
      |
      v
SQL Business Analysis
and Sales Analysis View
```

A separate Open Mirroring demonstration was also explored.

## Technologies Used

- Microsoft Fabric
- Dataflow Gen2
- Fabric Data Warehouse
- T-SQL
- Star Schema dimensional modeling
- Direct Lake semantic model
- Data Pipelines
- Open Mirroring
- Git and GitHub

## Dataset

**Source:** [Global Superstore Sales Dataset](https://github.com/rupesh-gupta-data/global-superstore-sales-analysis)

The project uses the Global Superstore dataset containing 51,290 sales records and 24 columns.

The data includes:
- Orders and shipping information
- Customer details
- Product categories and descriptions
- Geographic information
- Sales, quantity, discount, profit, and shipping cost

## Data Ingestion and Transformation

Data was ingested from the original CSV file using Dataflow Gen2 and loaded into the Fabric Warehouse staging table:

`dbo.stg_RawOrders`

The ingestion process included:
- Repair of garbled accented text in the CSV (for example, São Paulo) before loading
- Data type conversion
- Date parsing using the English (UK) locale
- Preparation of columns for warehouse loading

The staging table contains 51,290 records.

## Data Warehouse Design

The warehouse follows a Star Schema with one fact table and four dimension tables.

| Table | Description | Rows |
|---|---|---:|
| FactSales | Sales transactions and measures | 51,290 |
| DimCustomer | Customer information | 1,590 |
| DimProduct | Product information | 10,768 |
| DimLocation | Geographic information | 3,819 |
| DimDate | Order date attributes | 1,461 |

The fact table connects to each dimension through surrogate keys, enabling structured analytical queries.

## Data Validation

Validation was performed throughout the warehouse implementation.

Key results:

- 51,290 staging records successfully loaded.
- 51,290 records in the final FactSales table.
- 51,290 unique sales lines.
- No duplicate row IDs in staging.
- No duplicate natural keys in the dimension tables.
- All fact records successfully matched records in all four dimensions.
- Staging and FactSales sales and profit totals matched.

| Measure | Total |
|---|---:|
| Sales | 12,642,507.25 |
| Profit | 1,467,456.67 |

## Business Analysis

SQL queries were developed to analyze:

- Sales and profit by product category
- Yearly sales performance
- Regional performance
- Top-selling products
- Customer segment performance
- Monthly sales trends

Key findings:

- Technology generated the highest sales and profit among product categories.
- 2014 was the strongest year by sales.
- Central was the leading region by sales.
- Consumer customers generated approximately 51.5% of total sales.
- November and December were among the strongest sales months.
- Southeast Asia showed comparatively low profitability relative to sales.

A reusable SQL view, `dbo.vw_SalesAnalysis`, was also created to combine sales information with customer, product, date, and location attributes.

## Pipeline Orchestration

A Microsoft Fabric Data Pipeline runs the Dataflow Gen2 ingestion, then rebuilds the dimension tables and FactSales using Script activities. The full pipeline ran successfully.

## Open Mirroring Demonstration

Open Mirroring was explored separately using a small demonstration dataset.

The initial replication successfully processed four records in the `OrdersDemo` table.

An incremental update test was also initiated, but its successful completion was not verified. It is therefore not considered part of the validated main warehouse workflow.

## Project Screenshots

### Fabric Workspace
![Workspace](screenshots/workspace.png)

### Dataflow Gen2
![Dataflow Gen2](screenshots/dataflow_gen2.png)

### Pipeline
![Pipeline](screenshots/pipeline.png)

### Fabric Warehouse
![Warehouse](screenshots/warehouse.png)

### Star Schema
![Star Schema](screenshots/star_schema.png)

### Power BI Report
![Power BI Report](screenshots/report.png)

## Repository Structure

```text
Fabric-Data-Warehouse/
│
├── data/
│   └── Raw_Orders.csv
│
├── sql/
│   ├── 01_Staging_Validation.sql
│   ├── 02_Create_Dimensions.sql
│   ├── 03_Create_FactSales.sql
│   ├── 04_FactSales_Validation.sql
│   ├── 05_Dimension_Duplicate_Checks.sql
│   ├── 06_Business_Analysis.sql
│   ├── 07_Create_Sales_Analysis_View.sql
│   └── 08_Validate_Sales_Analysis_View.sql
│
├── documentation/
│   ├── Project_Overview.md
│   ├── Data_Model.md
│   ├── Data_Validation.md
│   ├── Business_Analysis.md
│   └── Screenshots.md
│
├── screenshots/
│   ├── workspace.png
│   ├── dataflow_gen2.png
│   ├── pipeline.png
│   ├── warehouse.png
│   └── star_schema.png
│
└── README.md
```

## Documentation

Additional project documentation:

- [Project Overview](documentation/Project_Overview.md)
- [Data Model](documentation/Data_Model.md)
- [Data Validation](documentation/Data_Validation.md)
- [Business Analysis](documentation/Business_Analysis.md)
- [Screenshots](documentation/Screenshots.md)

## Conclusion

This project demonstrates the implementation of a Microsoft Fabric data warehouse, covering data ingestion, transformation, dimensional modeling, data validation, pipeline orchestration, and SQL-based business analysis.

It provides practical experience with Microsoft Fabric and the core concepts involved in building an analytical data platform.
