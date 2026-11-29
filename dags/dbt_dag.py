import os
from datetime import datetime

from cosmos import DbtDag, ProjectConfig, ProfileConfig, ExecutionConfig

profile_config = ProfileConfig(
    profile_name = "data_pipeline",
    target_name = "dev",
    profiles_yml_filepath = "/usr/local/airflow/include/profiles.yml",
)

dbt_snowflake_dag = DbtDag(
    project_config = ProjectConfig("/usr/local/airflow/dags/data_pipeline"),
    operator_args = {"install_deps": True},
    profile_config = profile_config,
    execution_config = ExecutionConfig(dbt_executable_path = f"{os.environ['AIRFLOW_HOME']}/dbt_venv/bin/dbt"),
    schedule = "@daily",
    start_date = datetime(2026, 11, 20),
    catchup = False,
    dag_id = "dbt_dag"
)