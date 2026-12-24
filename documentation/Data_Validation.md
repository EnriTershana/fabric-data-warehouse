# Global Superstore – Data Validation

## 1. Staging Validation

The staging table `dbo.stg_RawOrders` was checked for record counts, unique identifiers, and duplicate row IDs.

| Validation | Result |
|---|---:|
| Total rows | 51,290 |
| Unique order IDs | 25,035 |
| Unique order ID and customer pairs | 25,753 |
| Unique customers | 1,590 |
| Unique product IDs | 10,292 |
| Unique product ID and name pairs | 10,768 |
| Duplicate row IDs | 0 |

## 2. Dimension Table Validation

Each dimension table was checked for duplicate natural keys.

| Dimension | Rows | Duplicate natural keys |
|---|---:|---:|
| DimCustomer | 1,590 | 0 |
| DimProduct | 10,768 | 0 |
| DimLocation | 3,819 | 0 |
| DimDate | 1,461 | 0 |

## 3. Fact Table Validation

The fact table was checked for row counts, unique sales lines, and financial totals.

| Validation | Result |
|---|---:|
| FactSales rows | 51,290 |
| Unique sales lines | 51,290 |
| Total sales | 12,642,507.25 |
| Total profit | 1,467,456.67 |

## 4. Staging and Fact Comparison

The sales and profit totals in FactSales were compared against the original staging table.

| Measure | Staging | FactSales |
|---|---:|---:|
| Sales | 12,642,507.25 | 12,642,507.25 |
| Profit | 1,467,456.67 | 1,467,456.67 |

Small differences may occur in the underlying decimal calculations due to floating-point precision.

## 5. Relationship Validation

All 51,290 fact records successfully matched records in all four dimension tables:

- Customer
- Product
- Location
- Date

## 6. Conclusion

The validation results confirm that the final warehouse contains 51,290 sales records, the dimension natural keys are unique, and the fact table totals match the staging data.