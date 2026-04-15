# SaaS Data Engineering Pipeline

This repository contains the infrastructure, data generation scripts, and orchestration logic to build an end-to-end modern data stack. 

Our pipeline extracts synthetic SaaS data (relational, non-relational, and JSON logs), loads it into a central DuckDB warehouse using Airflow, and transforms it into business-ready metrics using dbt.

---

## 🏗️ Project Architecture & Workflow

1. **Data Generation:** We simulate a SaaS business, logging user interactions into JSON files and transactional data (users, subscriptions, payments) into a live MySQL database.
2. **Extraction & Load (Airflow):** An hourly DAG connects to the MySQL database, MinIO object storage, and local JSON logs to extract the latest records and load them into a central **DuckDB** database.
3. **Transformation (dbt):** Triggered hourly via `dbt build`, this layer cleans the raw data (Staging), tests for anomalies, and calculates final business metrics (Marts).
4. **Visualization:** A final dashboard connects to DuckDB to visualize the calculated metrics.

---

## 🛠️ Quick Start: Infrastructure Setup

You will need [Docker Desktop](https://www.docker.com/products/docker-desktop/) installed on your machine.

1. **Clone this repository** to your local machine into some new created folder.
2. Open your terminal in the project root folder.
3. Run the following command to spin up the infrastructure:
   ```bash
   docker compose up -d
   ```

### 🔐 Access Credentials

| Service | URL | Username | Password / Access |
| :--- | :--- | :--- | :--- |
| **Airflow UI** | `http://localhost:8080` | `admin` | *Find in Docker Desktop logs for `airflow_web`* |
| **MinIO UI** | `http://localhost:9001` | `admin` | `password123` |
| **MySQL DB** | `localhost:3307` | `admin` | `password123` (Schema: `saas_production`) |

> **Note on Airflow Password:** Go to Docker Desktop -> `final_project_dataeng` -> `airflow_web` -> Logs. Look for `Login with username: admin password: [YOUR_RANDOM_PASSWORD]`.

---

## 📂 Data Seeding & File Uploads

When you start Docker, the storage containers are empty. You must manually route the generated data to the correct locations:

1. **The JSON Logs:** * Leave `raw_events.json` exactly where it is inside the `data` folder. Airflow reads it directly from here.
2. **The MySQL Data:** * Open **MySQL Workbench**.
   * Create a new connection to `localhost` on port `3307` (User: `admin`, Pass: `password123`, Default Schema: `saas_production`).
   * Use the Table Data Import Wizard to upload: `raw_users.csv`, `raw_subscriptions.csv`, and `raw_payments.csv`.
3. **The MinIO Data:** * Log into the MinIO UI.
   * Create a new bucket named `marketing`.
   * Upload the `raw_marketing_spend.csv` file into this bucket.

---

## 📊 Business Metrics Glossary

Our final dbt Marts layer must calculate the following core metrics:

### Hourly Tags(those are calculater hourly)
* **Active Learners:** Count of unique users active in the last hour (derived from JSON logs).
* **New Purchases:** The amount of initial purchases made during a given hour by new users.

### Daily Tags (calculated daily)
* **DARPPU (Daily Average Revenue Per Paying User):** Total daily revenue divided by the unique number of paying users.
* **WPAU (Weekly Paid Active Users):** Users who had >= 1 `general_activity` event in a rolling 7-day window AND hold an active subscription.
* **LTV (Lifetime Value):** Total revenue generated vs. lifespan (Requires an **Incremental Model**).

---

## 🧹 Transformation Rules (dbt Staging)

Our generated data contains intentional anomalies to simulate real-world data engineering challenges. So it needs to pe prepared before the stg layer)

---

## 🗄️ Data Dictionary / Sources

### 1. The Seed Files (dbt `seeds/` folder)
* **`seed_country_mapping.csv`**: Maps 2-letter ISO `country_code` to full `country_name` and `region`.
* **`seed_subscription_plans.csv`**: Maps `plan_id` to `plan_name`, `monthly_price_usd`, and `billing_cycle`.

### 2. MinIO Source (Object Storage)
* **`raw_marketing_spend.csv`**: Tracks daily ad spend to calculate Customer Acquisition Cost (CAC) and ROMI. (Columns: `date`, `platform`, `spend_usd`, `clicks`, `impressions`).

### 3. JSON Source (Local File Storage)
* **`raw_events.json`**: Application logs tracking user behavior, device usage, and engagement timestamps.

### 4. MySQL Sources (OLTP Database)
* **`raw_users`**: Core demographic data (`user_id`, `email`, `signup_timestamp`, `country_code`).
* **`raw_subscriptions`**: Tracks subscription lifecycles (`subscription_id`, `user_id`, `plan_id`, `status`, `start_date`, `canceled_at`).
* **`raw_payments`**: Transactional ledger (`payment_id`, `user_id`, `amount_usd`, `payment_timestamp`, `transaction_type`).
