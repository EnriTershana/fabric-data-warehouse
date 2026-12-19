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
| Data Pipeline | Orchestrate the ingestion process |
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
