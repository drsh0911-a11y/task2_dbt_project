# dbt Seeds → Staging → Mart

A dbt project that loads CSV **seeds** into Snowflake and builds a customer summary mart.

```mermaid
graph LR
    A[seeds/raw_customers.csv] --> B[stg_customers]
    C[seeds/raw_orders.csv] --> D[stg_orders]
    B --> E[customer_order_summary]
    D --> E
```

`customer_order_summary` gives each customer's total number of orders and total spend
(LEFT JOIN, so customers without orders show 0).

## Run
```bash
dbt seed && dbt run
```
Requires a `profiles.yml` with a Snowflake connection (not committed).
