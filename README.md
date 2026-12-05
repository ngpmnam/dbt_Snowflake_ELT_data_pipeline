# Airflow dbt Snowflake Pipeline

An Apache Airflow project that orchestrates a dbt project against Snowflake. The `dbt_dag` workflow leverages [Astronomer Cosmos](https://astronomer.github.io/astronomer-cosmos/) to turn the dbt project in `dags/data_pipeline` into Airflow tasks.

## Dataset and Business Question
The project uses Snowflake’s `TPCH_SF1` data to demonstrate a hypothetical daily order-data workflow. In a real-world scenario, an upstream system would deliver a new batch of orders each day. Airflow would schedule dbt to process each batch, transform the line-item data into mart models to answer the business question: **How do customers and products drive orders and revenue?**

## What the pipeline does

The DAG is scheduled to run daily to produce end-of-day (EOD) marts. Cosmos installs the dbt package dependencies and executes the dbt models and tests. The dbt project reads Snowflake's sample TPCH `ORDERS`, `LINEITEM`, `PART`, `CUSTOMER`, `NATION`, `REGION` tables, builds staging, intermediate, and mart models, and defines source and model tests.

## Dags overview

![Model Dependency](assets/Model_Dependency.png)

## Project layout

```text
.
├── dags/
│   ├── dbt_dag.py          # Airflow DAG definition
│   └── data_pipeline/      # dbt project (models, tests, macros, packages)
├── include/                # Local dbt profile and Snowflake private key
├── Dockerfile              # Astro Runtime image and dbt-snowflake installation
├── requirements.txt        # Airflow Python dependencies
└── airflow_settings.yaml   # Local Airflow settings; not committed
```

## Requirements

- Docker
- [Astronomer CLI](https://docs.astronomer.io/astro/cli/install-cli)
- Access to a Snowflake account with permission to query the configured sample data and create the dbt models

## Configure Snowflake

The DAG loads the dbt profile from `include/profiles.yml` inside the Airflow container. Configure the `data_pipeline` profile and its `dev` target for your Snowflake account. The current profile setup uses a private key at `include/rsa_key.p8`; ensure the configured key path and authentication settings match your local setup.

Keep credentials and private keys out of Git. The repository's `.gitignore` excludes `include/profiles.yml` and `include/rsa_key.p8`; provide your own local files before starting Airflow. For a deployed environment, store credentials in its secrets or connection management system rather than committing local credential files.

## Run locally

From the project root, start the local Airflow environment:

```bash
astro dev start
```

Open the Airflow UI at <http://localhost:8080/>. Find `dbt_dag` in the DAG list, enable it, and trigger a run to execute it immediately. The schedule is `@daily`; the DAG has `catchup=False`.

Stop the local environment with:

```bash
astro dev stop
```

The Docker image creates a dedicated Python virtual environment for dbt and installs `dbt-snowflake`. Airflow dependencies, including Cosmos and the Snowflake provider, are listed in `requirements.txt`.

## Notes

- The dbt project is under `dags/data_pipeline`; its own README documents that project in more detail.
- dbt's `target/`, `dbt_packages/`, and `logs/` output is ignored by Git. Cosmos installs dbt dependencies when the DAG runs.
- `airflow_settings.yaml`, `include/profiles.yml`, and `include/rsa_key.p8` are local configuration and are excluded from Git.