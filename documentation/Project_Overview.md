# Global Superstore – Data Warehouse Project Overview

## 1. Project Objective

The objective of this project is to build an end-to-end sales data warehouse using Microsoft Fabric.

The project transforms raw sales data into a structured Star Schema, validates data quality, and prepares the data for business analysis using SQL and a Direct Lake semantic model.

## 2. Dataset

**Source:** [Global Superstore Dataset](https://github.com/rupesh-gupta-data/global-superstore-sales-analysis)

The dataset contains 51,290 sales records and 24 columns, including:

- Order and shipping information
- Customer details
- Product details
- Geographic information
- Sales, quantity, discount, profit, and shipping cost

## 3. Architecture

The main data flow is:

Raw CSV → Dataflow Gen2 → Staging Table → Warehouse Star Schema → Direct Lake Semantic Model → Business Analysis

A separate Open Mirroring demonstration was also explored.

## 4. Microsoft Fabric Components

| Component | Purpose |
|---|---|
| Dataflow Gen2 | Ingest and transform raw CSV data |
| Fabric Warehouse | Store staging and dimensional tables |
| SQL Queries | Create, validate, and analyze warehouse data |
| Data Pipeline | Run ingestion and rebuild the warehouse tables |
| Direct Lake Semantic Model | Provide a model for analytical reporting |
| Open Mirroring | Demonstrate mirrored data ingestion |

## 5. Data Warehouse Design

The warehouse uses a Star Schema consisting of one fact table and four dimension tables.

**Fact table:**
- `FactSales`

**Dimension tables:**
- `DimCustomer`
- `DimProduct`
- `DimLocation`
- `DimDate`

The fact table contains sales measures and foreign keys linking it to the four dimensions.

## 6. Data Validation

Validation included:

- Staging row counts and distinct identifiers
- Duplicate checks on row IDs and dimension keys
- FactSales row count and sales and profit totals compared with staging
- Matching of every fact row to all four dimensions
- Comparison of the sales analysis view with FactSales

FactSales contains 51,290 rows, with total sales of 12,642,507.25 and total profit of 1,467,456.67. See [Data Validation](Data_Validation.md).

## 7. Business Analysis

SQL queries cover categories, years, regions, products, customer segments and monthly trends. See [Business Analysis](Business_Analysis.md).

## 8. Current Limitations

- The pipeline runs the Dataflow Gen2 ingestion only. The dimension and fact scripts are run manually.
- The Power BI report is a single overview page with three measures.
- The Open Mirroring incremental update test was not verified.
