# Payment Analytics with dbt
## Prerequisites

- Docker Desktop
- Docker Compose
- Git

## Overview

This project demonstrates an end-to-end analytics engineering workflow using **dbt** and **PostgreSQL**. Raw transactional and reference datasets are loaded into PostgreSQL as seed tables, transformed into staging models, and then modeled into analytical dimensions and facts following data warehousing best practices.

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

```text
CSV Files (Seeds)
        │
        ▼
PostgreSQL
        │
        ▼
dbt Seeds
        │
        ▼
Staging Models
        │
        ▼
Mart Models
        │
        ▼
Analytics & Reporting
```

---

## Getting Started

### Clone the repository

```bash
git clone https://github.com/<your-username>/payment-analytics.git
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

## Data Model

### Staging Layer

The staging layer standardizes raw data by:

* Renaming columns
* Cleaning string values
* Converting data types
* Removing unnecessary fields

Example models:

* `stg_transaction`
* `stg_merchants`
* `stg_class`
* `stg_loyalty_points`
* `stg_loyalty_benefits`

---

### Mart Layer

The mart layer creates business-ready datasets for reporting and analytics.

Example models:

* `dim_loyalty_point`
* Additional fact and dimension models

---

## Features

* Modular ELT pipeline with dbt
* Reusable SQL transformations
* Dockerized development environment
* PostgreSQL data warehouse
* Layered data modeling (Staging → Mart)
* Version controlled with Git

---

## Future Improvements

* Add fact tables
* Implement dbt tests
* Add snapshots
* Generate dbt documentation
* Integrate Apache Airflow for orchestration
* Deploy to cloud data warehouse

---

## License

This project is intended for educational and portfolio purposes.
