from airflow import DAG
from airflow.decorators import task
from datetime import datetime
from airflow.providers.mysql.hooks.mysql import MySqlHook
import os
import json
import pandas as pd
import duckdb
import boto3
import subprocess

DAG_FOLDER = os.path.dirname(__file__)
DATA_DIR = os.path.join(DAG_FOLDER, "..", "data")
DUCKDB_PATH = os.path.join(DATA_DIR, "DE_final_project.duckdb")

with DAG(
    dag_id="saas_pipeline",
    start_date=datetime(2026, 1, 1),
    schedule="@hourly",
    catchup=False,
) as dag:

    @task
    def load_mysql():
        mysql_hook = MySqlHook(mysql_conn_id='saas_mysql')
        tables = ["source_users", "source_subscriptions", "source_payments"]
        conn = duckdb.connect(database=DUCKDB_PATH)
        for table in tables:
            df_mysql = mysql_hook.get_pandas_df(f"SELECT * FROM {table}")
            conn.execute(f"DROP TABLE IF EXISTS {table}")
            conn.execute(f"CREATE TABLE {table} AS SELECT * FROM df_mysql")
        conn.close()

    @task
    def load_json():
        json_path = os.path.join(DATA_DIR, "raw_events.json")
        with open(json_path, "r") as f:
            data = json.load(f)
        df_json = pd.json_normalize(data)
        conn = duckdb.connect(database=DUCKDB_PATH)
        conn.execute("DROP TABLE IF EXISTS source_events")
        conn.execute("CREATE TABLE source_events AS SELECT * FROM df_json")
        conn.close()

    @task
    def load_minio():
        s3 = boto3.client(
            "s3",
            endpoint_url="http://minio:9000",
            aws_access_key_id="admin",
            aws_secret_access_key="password123"
        )
        object = s3.get_object(Bucket="marketing", Key="raw_marketing_spend.csv")
        df_minio = pd.read_csv(object["Body"])
        conn = duckdb.connect(database=DUCKDB_PATH)
        conn.execute("DROP TABLE IF EXISTS source_marketing_spend")
        conn.execute("CREATE TABLE source_marketing_spend AS SELECT * FROM df_minio")

        conn.close()

    @task
    def run_dbt():
        subprocess.run(
            ["dbt", "build", "--profiles-dir", "/opt/airflow/dbt"],
            cwd="/opt/airflow/dbt",
            check=True
        )

    mysql_task = load_mysql()
    json_task = load_json()
    minio_task = load_minio()
    dbt_task = run_dbt()

    [mysql_task, json_task, minio_task] >> dbt_task