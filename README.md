# 2026-01-21 Take home assignment - Ansel Boero

# Introduction

This project demonstrates an end-to-end ELT (Extract, Load, Transform) pipeline designed to ingest raw data from Excel sources and transform it into actionable business insights. Using Python, SQL, and dbt, the pipeline processes raw information into a refined data warehouse structure to answer key performance indicators regarding store sales, product trends, and device usage.

  ## Data Architecture

The pipeline is structured into three distinct layers to ensure modularity and data integrity:

- Staging Layer: Handles the initial ingestion of .xlsx source files. This layer focuses on data cleansing, including standardized renaming, schema enforcement, and type casting.

- Dimensional Layer: Transforms staged data into a normalized Star Schema. This layer organizes data into Fact and Dimension tables, optimizing the warehouse for analytical performance.

- Mart Layer (Analytics): The final presentation layer. Each data mart is built to answer specific business questions, such as store rankings, country-level typologies, and transaction velocity.

![High Level Diagram](assets/high_level_diagram.png)
The dimensional layer requires more attention. `fct_transactions` is the fact table where all the transactions are recorded. Data can be split across multiple dimensions, such as stores, devices, countries, etc.

<img src="assets/conceptual_model.png" width="500" />
The dimensional layer follows the star schema design approach and it is normalized in third normal form. Normalization might not be efficient in OLAP systems, but it helps keeping separation of meaning between the different entities, allowing for further refactoring.

In this assignment, the Marts layer contains one dbt model per question. In general, the best practice would require the creation of aggregates. For the scope of this POC I thought that having one model per question, might show the power and flexibility of the dimensional layer.

# How to execute the code

The project has been created via `uv`.
The local database where queries will be executed and data will be stored is DuckDb (DuckDb's CLI version is recommended, you can install it via `brew install duckdb`)

- Create an environment

```
  uv venv
```

- Install the dependencies
```
uv pip install -r pyproject.toml
```

- move to the sumup_dbt project `cd sumup_dbt`
- Execute dbt seed first
```
uv run dbt seed
```

- execute dbt run
```
uv run dbt run -f
```

Database is stored at `/data/1_dwh/sumup_dwh.duckdb`path.

You can check the results by querying the databse
```
duckdb data/1_dwh/sumup_dwh.duckdb
```

```
select *
from mrt_top_10_sold_products;
```

which will produce the following result

![[Pasted image 20260121184939.png]]

# Notes and next step
The POC is a working solution far from being perfect. Source data is dirty and I wouldn't share the results with stakeholders. These are the 3 next steps I would take in order to improve the quality of the product (Assuming that a Data infrastructure is already implemented and all I need to work on is related to DBT and data modeling):
- Talk with Data Producer: Many things look wrong:
	- In transactions, same SKU might have different product names/categories. I would ask if SKU is unique by customer ID (even though from the data we can notice that still, it's not)
	- Some Transactions were recorded before the store was actually created, leading to referential integrity error
	- I need to ask for better clarifications about data types: for instance some product SKUs are string, I would need to better understand how to cast the data.
	- Move away from seed and ask engineers to implement dimensions in the backend.
	- ask more clarifications about business logic, for example what's the meaning of `happened_at`.
	- In general, .Xlsx is not the best format when it comes to data ingestion. I would need to start a discussion with engineers about alternatives
- Improve documentation: Some _models.yml_ files are lacking table and column descriptions. Better documentation can support the development of a Data Catalogue solution, enabling more self-service initiatives.
- More testing: I would add unit tests and DBT's Built-in generic tests and start thinking about Data Observabilities opportunities.