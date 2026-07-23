# cloudmart_analytics
End-to-End Data Engineering Pipeline using AWS S3, Snowflake, dbt, SQL &amp; Power BI.
<img width="1536" height="1024" alt="project architecture" src="https://github.com/user-attachments/assets/724aa5b7-66ce-4e19-9902-8c4eed85b58a" />


An end-to-end cloud analytics project built using **AWS S3, Snowflake, dbt Cloud, SQL, and Power BI**. This project demonstrates how raw e-commerce data can be transformed into clean, analytics-ready datasets using dbt and visualized through interactive Power BI dashboards.

---

# 📌 Project Overview

CloudMart Analytics is designed to simulate a real-world modern data analytics pipeline. Raw CSV files are stored in AWS S3, loaded into Snowflake, transformed using dbt Cloud, and finally visualized in Power BI to generate meaningful business insights.

The project follows a modular transformation approach where raw data is cleaned, standardized, tested, and organized into business-friendly analytical models.

---

# 🛠️ Tech Stack

| Technology | Purpose |
|------------|---------|
| AWS S3 | Data Lake for storing raw CSV files |
| Snowflake | Cloud Data Warehouse |
| dbt Cloud | Data Transformation & Testing |
| SQL | Data Cleaning & Modeling |
| Power BI | Data Visualization & Reporting |
| Git & GitHub | Version Control |

---

# 🏗️ Project Architecture

```
                Raw CSV Files
                       │
                       ▼
                  AWS S3
                       │
                       ▼
                 Snowflake RAW
                       │
                       ▼
             dbt Cloud Transformations
          (Staging → Intermediate → Marts)
                       │
                       ▼
              Analytics Ready Models
                       │
                       ▼
                Power BI Dashboards
```

---

# 📂 Project Structure

```
cloudmart_analytics/

│── analyses/
│── macros/
│── models/
│   ├── staging/
│   ├── intermediate/
│   ├── marts/
│── seeds/
│── snapshots/
│── tests/
│── dbt_project.yml
│── packages.yml
│── README.md
```

---

# 🔄 Data Pipeline

1. Raw e-commerce CSV files are uploaded to AWS S3.
2. Data is loaded into Snowflake.
3. dbt Cloud performs data cleaning and transformations.
4. Staging models standardize the raw data.
5. Intermediate models prepare reusable datasets.
6. Mart models generate business-ready tables.
7. Power BI connects to Snowflake and creates interactive dashboards.

---

# 📊 dbt Models

### Staging Models

- stg_customers
- stg_orders
- stg_order_items
- stg_products
- stg_payments
- stg_reviews
- stg_sellers
- stg_category_translation

### Intermediate Models

- int_orders_enriched
- int_products_translated

### Mart Models

- dim_customers
- dim_products
- dim_sellers
- fct_order_items
- fct_orders



---

# ✅ Data Quality Testing

The project includes dbt tests such as:

- Unique Tests
- Not Null Tests
- Relationship Tests
- Accepted Values Tests

These tests help ensure data quality before it reaches reporting dashboards.

---

# 📈 Power BI Dashboards

The project includes interactive dashboards covering:

- Executive Sales Overview
- Monthly Sales Performance
- Customer Analysis
- Product Performance
- Revenue Analysis

---

# 📸 Project Screenshots

## Architecture

<img width="1536" height="1024" alt="project architecture" src="https://github.com/user-attachments/assets/1fa567c9-c8ad-4846-92d0-be33edb09706" />


---

## dbt Lineage Graph

<img width="1807" height="810" alt="Lineage Graph" src="https://github.com/user-attachments/assets/63657336-600a-4976-a45e-643098bce014" />


---

## Power BI Dashboard

<img width="1830" height="882" alt="Sales Overview" src="https://github.com/user-attachments/assets/a3983b6f-726b-4c99-9684-9a7af98c2110" />
<img width="1337" height="881" alt="Customer Analysis " src="https://github.com/user-attachments/assets/0e060869-a599-4918-bf8f-ee45c41de151" />
<img width="1321" height="817" alt="Product Performance" src="https://github.com/user-attachments/assets/a78aafdc-f02d-455d-a780-0951289992df" />
<img width="1917" height="1078" alt="Seller Analysis (2)" src="https://github.com/user-attachments/assets/2713c4d4-bba2-4de5-ba2d-8d84b4af062b" />


---

# ▶️ How to Run the Project

Clone the repository

```bash
git clone https://github.com/yourusername/cloudmart_analytics.git
```

Install dbt dependencies

```bash
dbt deps
```

Run models

```bash
dbt run
```

Run tests

```bash
dbt test
```

Generate documentation

```bash
dbt docs generate
```

Serve documentation

```bash
dbt docs serve
```

---

# 📚 Key Concepts Demonstrated

- ELT Pipeline
- Cloud Data Warehouse
- Data Modeling
- Modular SQL Transformations
- Data Validation
- Analytics Engineering
- Version Control using Git
- Business Intelligence Reporting

---

# 🚀 Future Improvements

- Incremental Models
- Snapshot Implementation
- CI/CD Integration
- Automated Data Quality Monitoring
- Orchestration using Apache Airflow

---

# 👩‍💻 Author

**Naushin Sayyed**

Data Engineer | Snowflake | dbt | SQL | Power BI | AWS

---

⭐ If you found this project useful, feel free to star the repository.
