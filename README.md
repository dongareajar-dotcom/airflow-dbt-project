# 🛒 Walmart Airflow + dbt + Databricks Data Engineering Project

An end-to-end Data Engineering project that demonstrates how to build a modern ETL pipeline using **Apache Airflow**, **dbt**, **Databricks**, **Unity Catalog**, and **PostgreSQL (Ghost DB)** following the **Medallion Architecture (Bronze → Silver → Gold)**.

---

# 📌 Project Architecture

<p align="center">
  <"<img width="1536" height="1024" alt="walmart" src="https://github.com/user-attachments/assets/aada214b-b634-40f9-81af-7479d0de4042" />
">
</p>

---

# 🚀 Tech Stack

| Technology | Purpose |
|------------|---------|
| Apache Airflow | Workflow Orchestration |
| dbt Core | SQL Transformations |
| Databricks | Data Processing |
| Unity Catalog | Data Governance |
| PostgreSQL (Ghost DB) | Source Database |
| Python | ETL Scripts |
| SQL | Data Transformation |
| Docker | Containerization |
| Git & GitHub | Version Control |

---

# 🏗 Architecture Flow

```text
PostgreSQL (Ghost DB)
          │
          ▼
 Apache Airflow DAG
          │
          ▼
Databricks Lakeflow Pipeline
          │
          ▼
 Unity Catalog
          │
 ┌────────┼─────────┐
 ▼        ▼         ▼
Bronze  Silver    Gold
          │
          ▼
      dbt Models
          │
          ▼
     Analytics / BI
```

---

# 📂 Project Structure

```text
airflow/
│
├── dags/
│   └── orchestrate.py
│
├── config/
│
├── Dockerfile
├── Docker-Compose.yaml
├── requirements.txt
│
└── walmart_project/
    ├── models/
    │   ├── Source/
    │   ├── silver_t/
    │   ├── silver_b/
    │   └── gold/
    ├── macros/
    ├── snapshots/
    ├── tests/
    ├── packages.yml
    └── dbt_project.yml
```

---

# ⚙️ Workflow

1. Read Walmart data from PostgreSQL
2. Airflow triggers the pipeline
3. Databricks ingests data into Bronze
4. dbt transforms Bronze → Silver
5. dbt builds Gold Layer
6. dbt Tests validate data quality
7. Data becomes available for analytics

---

# 🥉 Bronze Layer

- Raw Data Ingestion
- No Business Logic
- Append-only Data

Tables

- orders
- customers
- products
- employees
- stores

---

# 🥈 Silver Layer

- Remove Nulls
- Remove Duplicates
- Data Cleaning
- Data Standardization
- Type Casting

Tables

- customers_t
- orders_t
- products_t
- employees_t
- stores_t

---

# 🥇 Gold Layer

### Fact Tables

- fact_orders

### Dimension Tables

- dim_customers
- dim_products
- dim_employees
- dim_stores
- dim_date

---

# 🔄 Airflow DAG

```text
Start
   │
   ▼
Ingest CDC
   │
   ▼
Clean Target
   │
   ▼
dbt Source Freshness
   │
   ▼
dbt Run Silver
   │
   ▼
dbt Test
   │
   ▼
Build Gold Models
   │
   ▼
End
```

---

# ▶️ Run the Project

### Clone Repository

```bash
git clone https://github.com/<your-username>/airflow-dbt-project.git
```

### Start Docker

```bash
docker compose up -d
```

### Install dbt Packages

```bash
dbt deps
```

### Check Connection

```bash
dbt debug
```

### Run Models

```bash
dbt run
```

### Run Tests

```bash
dbt test
```

### Source Freshness

```bash
dbt source freshness
```

---

# 📊 Screenshots

## Architecture

```
images/architecture.png
```

## Airflow DAG

```
images/airflow_dag.png
```

## Databricks Bronze

```
images/bronze.png
```

## Databricks Silver

```
images/silver.png
```

## Databricks Gold

```
images/gold.png
```

## dbt Lineage

```
images/dbt_lineage.png
```

## dbt Run

```
images/dbt_run.png
```

---

# 📈 Future Improvements

- CI/CD with GitHub Actions
- Data Quality Monitoring
- Slack Notifications
- Incremental Models
- Production Deployment

---

# 👨‍💻 Author

**Sahil Dongare**

- GitHub: https://github.com/dongareajar-dotcom
- LinkedIn: *(Add your LinkedIn URL)*

---

## ⭐ If you found this project helpful, please give it a Star!
