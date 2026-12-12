from __future__ import annotations

import inspect
import logging
import pendulum

from airflow.sdk import dag, task
from airflow.providers.mysql.hooks.mysql import MySqlHook


# ============================================================
# KONFIGURASI
# ============================================================

MYSQL_CONN_ID = "mysql_warehouse"
RAW_DB = "raw_data"
STAGING_DB = "staging_area"
DWH_DB = "dwh"

# ============================================================
# DATA SOURCES
#
# Untuk menambah source baru:
# 1. Buat file baru di dags/ (misal: kesehatan.py)
# 2. Definisikan fungsi create_<nama>_tasks() di dalamnya
# 3. Import di bawah ini
# 4. Tambahkan entry ke list PIPELINE_TASKS
#    beserta api_base_url source masing-masing
# ============================================================

from dukcapil import create_dukcapil_tasks
from disnaker import create_disnaker_tasks
from dispenda import create_dispenda_tasks
from sda import create_sda_tasks
from pendidikan import create_pendidikan_tasks
from dinsos import create_dinsos_tasks
from kesehatan import create_kesehatan_tasks
from pangan import create_pangan_tasks
from infrastruktur import create_infrastruktur_tasks
from ketangguhanbencana import create_ketangguhanbencana_tasks
from perencanaan import create_perencanaan_tasks



PIPELINE_TASKS = [
    {
        "name": "dukcapil",
        "create_tasks": create_dukcapil_tasks,
        "api_base_url": "http://192.168.222.152:8010/api",
    },
    {
        "name": "disnaker",
        "create_tasks": create_disnaker_tasks,
        "api_base_url": "http://192.168.222.122:8000/api",
    },  
    {
        "name": "dispenda",
        "create_tasks": create_dispenda_tasks,
        "api_base_url": "http://host.docker.internal:8001/api",
    },
    {
        "name": "sda",
        "create_tasks": create_sda_tasks,
        "api_base_url": "http://host.docker.internal:8002/api",
    },
    {
        "name": "pendidikan",
        "create_tasks": create_pendidikan_tasks,
        "api_base_url": "http://10.140.214.15:5000/api",
    },
    {
        "name": "dinsos",
        "create_tasks": create_dinsos_tasks,
        "api_base_url": "http://192.168.222.205:8000/api",
    },
    {
        'name': 'kesehatan',
        "create_tasks": create_kesehatan_tasks,
        'api_base_url': "http://192.168.222.152:8011/api/kemenkes",
    },
    {
        'name': 'pangan',
        "create_tasks": create_pangan_tasks,
        'api_base_url': "http://192.168.222.152:8012/api/pangan",
    },
    {
        "name": "infrastruktur",
        "create_tasks": create_infrastruktur_tasks,
        "api_base_url": "http://192.168.222.57:8000/api"
    },
    {
        "name": "ketangguhanbencana",
        "create_tasks": create_ketangguhanbencana_tasks,
        "api_base_url": "http://192.168.222.57:8000/api",
    },
    {
        "name": "perencanaan",
        "create_tasks": create_perencanaan_tasks,
        "api_base_url": "http://host.docker.internal:8003/api",
    },
        
    # Contoh source baru dengan IP berbeda:
    # {
    #     "name": "kependudukan",
    #     "create_tasks": create_kependudukan_tasks,
    #     "api_base_url": "http://10.0.0.35:8080/api",
    # },
]



# ============================================================
# UTILITIES
# ============================================================

def get_mysql_hook():
    return MySqlHook(mysql_conn_id=MYSQL_CONN_ID)


def execute_sql(statements, params=None, max_retries=3, base_delay=1.0):
    """
    Menjalankan sekumpulan SQL dalam satu koneksi.
    statements: list of SQL strings
    params: optional list of parameter tuples for parameterized queries (same length as statements)
    max_retries: max retry attempts for deadlock (1213)
    base_delay: initial delay in seconds for exponential backoff
    """
    import time
    import MySQLdb

    for attempt in range(max_retries):
        hook = get_mysql_hook()
        conn = hook.get_conn()
        cursor = conn.cursor()

        try:
            cursor.execute("SET SESSION sql_require_primary_key = 0")
            for i, statement in enumerate(statements):
                if statement.strip():
                    logging.info(f"Executing SQL statement {i+1}/{len(statements)}: {statement[:100]}...")
                    if params and i < len(params) and params[i] is not None:
                        cursor.execute(statement, params[i])
                    else:
                        cursor.execute(statement)

            conn.commit()
            return  # success

        except MySQLdb.OperationalError as e:
            conn.rollback()
            error_code = e.args[0] if e.args else 0
            if error_code == 1213 and attempt < max_retries - 1:  # Deadlock
                delay = base_delay * (2 ** attempt)
                logging.warning(f"Deadlock detected (attempt {attempt + 1}/{max_retries}), retrying in {delay}s...")
                time.sleep(delay)
                cursor.close()
                conn.close()
                continue
            logging.error(f"Failed at statement {i+1}: {statement[:500]}")
            raise

        except Exception as e:
            conn.rollback()
            logging.error(f"Failed at statement {i+1}: {statement[:500]}")
            raise

        finally:
            try:
                cursor.close()
                conn.close()
            except Exception:
                pass


# ============================================================
# DAG
# ============================================================

@dag(
    dag_id="ETL-Warehouse",
    description="ETL API -> raw_data -> staging_area -> dwh",
    start_date=pendulum.datetime(
        2026, 9, 7,
        tz="Asia/Jakarta"
    ),
    schedule=None,
    catchup=False,
    tags=["magang", "etl", "data-warehouse"],
)
def etl_dukcapil_to_dwh():

    # ========================================================
    # TASK: MEMBUAT DATABASE RAW_DATA
    # ========================================================

    @task
    def create_raw_database():

        logging.info("Memeriksa database raw_data...")

        sql = f"""
        CREATE DATABASE IF NOT EXISTS `{RAW_DB}`
        CHARACTER SET utf8mb4
        COLLATE utf8mb4_0900_ai_ci;
        """

        execute_sql([sql])

        logging.info(
            "Database %s tersedia.",
            RAW_DB
        )

    # ========================================================
    # TASK: MEMBUAT DATABASE STAGING
    # ========================================================

    @task
    def create_staging_database():

        logging.info("Memeriksa database staging_area...")

        sql = f"""
        CREATE DATABASE IF NOT EXISTS `{STAGING_DB}`
        CHARACTER SET utf8mb4
        COLLATE utf8mb4_0900_ai_ci;
        """

        execute_sql([sql])

        logging.info(
            "Database %s tersedia.",
            STAGING_DB
        )

    # ========================================================
    # TASK: MEMBUAT DATABASE DWH
    # ========================================================

    @task
    def create_dwh_database():

        logging.info("Memeriksa database dwh...")

        sql = f"""
        CREATE DATABASE IF NOT EXISTS `{DWH_DB}`
        CHARACTER SET utf8mb4
        COLLATE utf8mb4_0900_ai_ci;
        """

        execute_sql([sql])

        logging.info(
            "Database %s tersedia.",
            DWH_DB
        )

    # ========================================================
    # SHARED SETUP TASKS
    # ========================================================

    t_raw = create_raw_database()
    t_staging = create_staging_database()
    t_dwh = create_dwh_database()

    t_raw >> t_staging >> t_dwh

    # ========================================================
    # DATA SOURCE PIPELINES
    #
    # Pipeline dieksekusi SEKUENSIAL antar-modul:
    # t_dwh >> extract_1 >> transform_1 >> load_1
    #                >> extract_2 >> transform_2 >> load_2
    #                ...
    # Ini memastikan tidak ada beban koneksi DB bersamaan.
    # ========================================================

    shared_kwargs = dict(
        execute_sql=execute_sql,
        get_mysql_hook=get_mysql_hook,
        raw_db=RAW_DB,
        staging_db=STAGING_DB,
        dwh_db=DWH_DB,
    )

    ACTIVE_PIPELINES = ["dispenda", "sda", "perencanaan"]

    prev_load = t_dwh

    for source in PIPELINE_TASKS:

        if source["name"] not in ACTIVE_PIPELINES:
            logging.info("Skip pipeline %s (not in ACTIVE_PIPELINES)", source["name"])
            continue

        logging.info(
            "Membuat pipeline untuk source %s...",
            source["name"],
        )

        source_kwargs = {
            **shared_kwargs,
            "api_base_url": source["api_base_url"],
        }

        sig_params = inspect.signature(
            source["create_tasks"]
        ).parameters

        filtered_kwargs = {
            k: v
            for k, v in source_kwargs.items()
            if k in sig_params
        }

        hasil_task = source["create_tasks"](**filtered_kwargs)

        if isinstance(hasil_task, dict):
            t_extract = hasil_task["extract_to_raw"]
            t_transform = hasil_task["transform_staging"]
            t_load = hasil_task["load_to_dwh"]

            prev_load >> t_extract
            t_extract >> t_transform
            t_transform >> t_load

            prev_load = t_load
        else:
            prev_load >> hasil_task
            prev_load = hasil_task


etl_dukcapil_to_dwh()