# Payment Analytics with dbt
## Prerequisites

- Docker Desktop
- Docker Compose
- Git

## Overview

This project demonstrates an end-to-end analytics engineering workflow using **dbt** and **PostgreSQL**. Raw transactional and reference datasets are loaded into PostgreSQL as seed tables, transformed into staging models, and then modeled into analytical dimensions and facts following data warehousing best practices.

> 📊 **Phân tích chi tiết:**  
> [Loyalty Cohort Retention Report](Analytics/Loyalty_Cohort_Retention_Report.md)

## Tech Stack

* **dbt Core**
* **PostgreSQL**
* **Docker & Docker Compose**
* SQL
* Git & GitHub

---

## Project Structure

```text
payment-analytics/
│
├── analyses/
├── macros/
├── models/
│   ├── stg/
│   └── marts/
├── seeds/
├── snapshots/
├── tests/
├── target/
├── dbt_project.yml
├── packages.yml
├── docker-compose.yml
└── README.md
```

---

## Data Flow

Source Tables
──────────────────────────────
Transactions
Merchant
Loyalty Points
Loyalty Class
Loyalty Benefits
        │
        ▼
Staging Models
──────────────────────────────
stg_transactions
stg_merchants
stg_loyalty_points
stg_loyalty_class
stg_loyalty_benefits
        │
        ▼
Mart Models
──────────────────────────────
fact_transaction
fact_loyalty_ranking
fact_cashback
fact_retention
dim_date
dim_merchant


## Getting Started

### Clone the repository

```bash
git clone https://github.com/hieuandres/payment-analytics.git
cd payment-analytics
```

### Start PostgreSQL

```bash
docker compose up -d
```

### All subsequent dbt commands should be executed inside the dbt container.

```bash
docker exec -it dbt bash
```

### Verify dbt connection

```bash
dbt debug
```

### Load seed data

```bash
dbt seed
```

### Build staging models

```bash
dbt run --select stg
```

### Build mart models

```bash
dbt run --select marts
```

### Build the entire project

```bash
dbt build
```

---

## dbt Commands

| Command             | Description                                          |
| ------------------- | ---------------------------------------------------- |
| `dbt debug`         | Verify project configuration and database connection |
| `dbt seed`          | Load CSV files into PostgreSQL                       |
| `dbt run`           | Build models                                         |
| `dbt test`          | Execute tests                                        |
| `dbt docs generate` | Generate documentation                               |
| `dbt docs serve`    | Launch dbt documentation                             |

---

