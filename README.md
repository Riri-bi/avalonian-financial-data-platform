# Avalonian Financial Data Platform

Microsoft Fabric | Data Engineering | Financial Analytics

**Developer:** Ria Orolfo Vergara  
**Project started:** December 15, 2026  
**Status:** In Progress — Initial Bronze Ingestion Implemented

## Project Background

I started this project to further develop my hands-on
data engineering skills using Microsoft Fabric, building
on my professional experience in business intelligence,
data transformation, and financial reporting.

I selected a lending business scenario because of my
previous experience working with financial services
organizations, particularly in reporting modernization,
portfolio analytics, and data modeling.

The objective is to build a financial data platform
from ingestion through analytical reporting, while
documenting my technical decisions, implementation
progress, and challenges along the way.

All datasets used in this project are synthetic.

## Current Implementation

The following components have been implemented:

- Microsoft Fabric workspace configuration
- Bronze Lakehouse setup
- Silver Lakehouse and Gold Warehouse provisioning
- Preparation of six synthetic financial datasets
- Customer CSV ingestion using Fabric Data Factory
- Source-to-destination schema mapping
- Customer Delta table creation
- SQL-based data quality validation
- Export of pipeline configuration for version control

The initial customer ingestion pipeline has been
executed successfully. Transformation, dimensional
modeling, and reporting are the next stages.

## Solution Architecture

```mermaid
flowchart TD
    A[Synthetic Financial Data] --> B[Fabric Data Factory]
    B --> C[Bronze Lakehouse]
    C --> D[SQL Data Quality Validation]
    D -. Planned .-> E[Silver Lakehouse]
    E -. Planned .-> F[Gold Warehouse]
    F -. Planned .-> G[Power BI Semantic Model]
    G -. Planned .-> H[Financial Dashboards]
```

Solid connections represent the implemented customer
ingestion and validation workflow. Dashed connections
represent planned implementation.

### Architecture Components

| Component | Purpose | Status |
|---|---|---|
| OneLake | Centralized data storage | Configured |
| LH_Bronze | Raw data ingestion | Initial implementation |
| LH_Silver | Data transformation | Provisioned |
| WH_Gold | Dimensional modeling | Provisioned |
| Power BI | Financial analytics | Planned |

## Source Data

The project simulates six financial business datasets.

| Dataset | Business Domain |
|---|---|
| customers.csv | Customer management |
| loan_applications.csv | Lending operations |
| loans.csv | Loan portfolio |
| products.csv | Financial products |
| repayments.csv | Collections |
| transactions.csv | Financial transactions |

[View synthetic datasets](data/synthetic/)

## Bronze Ingestion

The initial pipeline, PL_Bronze_Ingestion, uses a Copy
Data activity to load customer records from a CSV file
in OneLake into a Bronze Delta table.

| Configuration | Value |
|---|---|
| Source | customers.csv |
| Destination | dbo.raw_customers |
| Storage format | Delta table |
| Load approach | Full load / Overwrite |
| Orchestration | Fabric Data Factory |

I started with a single dataset to establish a
working ingestion and validation process before
extending the pipeline to other source datasets.

### Pipeline Execution

![Successful ingestion pipeline](docs/screenshots/04_pipeline_success.png)

[View pipeline configuration](fabric/pipelines/PL_Bronze_Ingestion.json)

## Data Quality Validation

After ingestion, I used the Lakehouse SQL analytics
endpoint to validate the customer table.

The validation checks include record counts,
customer ID uniqueness, missing values, and
registration date validity.

### Initial Validation Results

| Validation Metric | Result |
|---|---:|
| Total records | 1,000 |
| Unique customer IDs | 1,000 |
| Duplicate customer IDs | 0 |
| Missing customer IDs | 0 |
| Missing customer names | 0 |
| Missing regions | 0 |
| Invalid or missing dates | 0 |

These results apply to the initial synthetic customer
dataset and the implemented validation rules.

![Data quality validation](docs/screenshots/05_data_quality_validation.png)

[View SQL validation script](sql/data_quality/DQ_Bronze_Customers.sql)

## Technical Decisions

| Decision | Reason |
|---|---|
| Medallion architecture | Separate raw, transformed, and analytical data |
| Lakehouse for Bronze and Silver | Support Delta tables and future notebook transformations |
| Warehouse for Gold | Support SQL-based dimensional modeling and reporting |
| Full-load ingestion | Establish the initial baseline before introducing incremental processing |
| Synthetic financial data | Develop realistic business scenarios without exposing client information |

These decisions may be refined as the implementation
progresses.

## Challenges and Lessons Learned

During the initial ingestion implementation,
I encountered a source path configuration issue
in the Fabric Data Factory pipeline.

After reviewing and correcting the source
configuration, I successfully executed the pipeline
and validated the resulting customer table.

This stage reinforced the importance of checking
source paths, schema mappings, and ingestion results
before proceeding with downstream transformations.

## Reproducing the Implementation

1. Create a Microsoft Fabric workspace.
2. Create a Lakehouse named LH_Bronze.
3. Upload customers.csv to the landing directory.
4. Create a Fabric Data Factory pipeline.
5. Use the published pipeline configuration as a reference.
6. Configure the appropriate workspace and Lakehouse identifiers.
7. Execute the customer ingestion pipeline.
8. Run the SQL validation script using the SQL analytics endpoint.
9. Review the validation results.

An eligible Microsoft Fabric capacity is required.

The repository currently serves as a reference
implementation rather than an automated deployment package.

## Development Log

| Date | Milestone |
|---|---|
| 2026-12-15 | Fabric workspace and architecture provisioning |
| 2026-12-15 | Synthetic dataset preparation and upload |
| 2026-12-17 | Customer ingestion pipeline implementation |
| 2026-12-17 | Source path troubleshooting and correction |
| 2026-12-17 | Successful ingestion and SQL validation |
| 2026-12-29 | Pipeline export and GitHub repository setup |
| 2026-12-29 | Technical documentation and execution evidence |

## Current Limitations and Next Steps

The current implementation covers customer ingestion
and initial data quality validation.

My next development priorities are:

- [ ] Parameterize the ingestion pipeline
- [ ] Ingest the remaining financial datasets
- [ ] Implement automated data quality checks
- [ ] Develop Silver transformations using PySpark
- [ ] Build Gold fact and dimension tables
- [ ] Develop a Power BI semantic model and dashboard
- [ ] Implement incremental processing
- [ ] Improve monitoring, error handling, and deployment

## About the Developer

I am Ria Orolfo Vergara, a Business Intelligence
and Data Engineering professional with seven years
of industry experience across e-commerce,
enterprise operations, and financial services.

My professional background includes data warehouse
modernization, ETL/ELT development, report migration,
semantic modeling, financial analytics, and technical
team leadership.

I developed this independent project to strengthen
my data engineering capabilities and apply my
professional experience to an end-to-end Microsoft
Fabric implementation.