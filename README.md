# End-to-End Analytics Engineering Case Study

![Status](https://img.shields.io/badge/Status-Production_Ready-success?style=for-the-badge)
![Tech Stack](https://img.shields.io/badge/Stack-dbt_|_SQL_|_Python-blue?style=for-the-badge)
![Code Quality](https://img.shields.io/badge/Code_Quality-A+-success?style=for-the-badge)

> **Advanced SQL & dbt Data Modeling Project**  
> *Transforming raw e-commerce data into production-grade analytics.*

## 🎯 Executive Summary
This project demonstrates the transition from "Data Analyst" (ad-hoc queries) to **"Analytics Engineer"** (modular, tested, version-controlled data pipelines). 

It implements a full **Modern Data Stack** transformation layer using **SQL** (following **dbt** best practices) to model raw transactional data into clean Fact and Dimension tables, enabling advanced business metrics like **LTV**, **Retention**, and **Rolling Revenue**.

## 🏗 Architecture & Data Lineage

```mermaid
graph TD
    subgraph Raw Layer
        R_Orders[raw_orders]
        R_Cust[raw_customers]
    end

    subgraph Staging Layer [Cleaning & Deduplication]
        S_Orders(stg_orders) -->|Cleans| R_Orders
        S_Cust(stg_customers) -->|Standardizes| R_Cust
    end

    subgraph Marts Layer [Business Logic]
        F_Orders(fact_orders)
        D_Cust(dim_customers)
        
        S_Orders --> F_Orders
        S_Orders --> D_Cust
        S_Cust --> D_Cust
    end

    subgraph Analytics Layer [Executive Insights]
        A_Cohort[Cohort Retention]
        A_Rolling[Rolling Revenue]
        A_LTV[LTV Deciles]

        F_Orders --> A_Rolling
        F_Orders & D_Cust --> A_Cohort
        D_Cust --> A_LTV
    end

    style R_Orders fill:#f9f,stroke:#333
    style R_Cust fill:#f9f,stroke:#333
    style F_Orders fill:#bbf,stroke:#333
    style D_Cust fill:#bbf,stroke:#333
    style A_Cohort fill:#bfb,stroke:#333
    style A_Rolling fill:#bfb,stroke:#333
    style A_LTV fill:#bfb,stroke:#333
```

### 1. Staging Layer (`raw` -> `clean`)
*Located in: `models/staging/`*
- **Source-to-Target mapping**
- **Deduplication:** Handling duplicates using `ROW_NUMBER()`.
- **Type Casting:** Converting string currency and timestamps.
- **Business Logic:** Filtering cancelled orders early.

### 2. Marts Layer (The "Truth" Layer)
*Located in: `models/marts/`*
- **`dim_customers`**: A 360-degree view of the customer, aggregating lifetime value, order counts, and recency.
- **`fact_orders`**: The central transactional table, optimized for analysis with pre-calculated time dimensions.

### 3. Analytics Layer (The "Insight" Layer)
*Located in: `models/analytics/`*
- **Cohort Retention**: Solving the classic "Month 0 vs Month N" retention problem.
- **Rolling Metrics**: 30-Day moving averages using complex Window Functions.
- **LTV Segmentation**: Decile analysis to identify top 10% customers (`NTILE`).

## 🛠 Tech Stack & Skills
- **Advanced SQL**: CTEs, Window Functions (`SUM OVER`, `ROW_NUMBER`, `NTILE`), Self-Joins.
- **Analytics Engineering**: Modular Modeling (Staging -> Marts -> Analytics).
- **Data Quality**: Handling `nulls`, duplicates, and schema enforcement.
- **CI/CD**: Automated SQL linting via GitHub Actions.

## 🚀 How to Run (Mock Data)
Since this is a showcase, I have included a **Python Data Generator** to create realistic "Raw" CSVs compliant with the schema.

### Quick Start (Makefile)
```bash
# Install dependencies and generate data
make setup

# Run the data generator
make generate
```

### Manual Run
1. Install dependencies:
   ```bash
   pip install pandas faker
   ```
2. Run the generator:
   ```bash
   python generate_data.py
   ```
   *This will output `raw_orders.csv`, `raw_customers.csv`, etc., into a `seeds/` directory.*

## 📂 Project Structure
```text
advanced-analytics-engineering/
├── models/
│   ├── staging/        # Clean raw data
│   ├── marts/          # Core Dimensions & Facts
│   └── analytics/      # High-level BI metrics
├── seeds/              # (Generated) Raw CSVs
├── tests/              # Schema validation
├── .github/            # CI/CD Workflows
└── generate_data.py    # Python script to generate mock enterprise data
```

---
*Built by [Omii Chauhan](https://www.linkedin.com/in/omii-chauhan/)*
