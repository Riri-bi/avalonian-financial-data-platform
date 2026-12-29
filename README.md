
# Avalonian Financial Data Platform

### Microsoft Fabric | Data Engineering | Financial Analytics

![Microsoft Fabric](https://img.shields.io/badge/Microsoft-Fabric-117865)
![SQL](https://img.shields.io/badge/SQL-Data%20Engineering-blue)
![Architecture](https://img.shields.io/badge/Architecture-Medallion-orange)
![Status](https://img.shields.io/badge/Status-Active%20Development-brightgreen)
![Updates](https://img.shields.io/badge/Development-Daily%20Updates%20Planned-blue)

> [!NOTE]
> **Active Development Portfolio**
>
> This project is actively maintained, with daily development and incremental updates planned.
>
> New pipelines, transformation logic, data models, validation processes, and documentation will be added as implementation progresses.
>
> This repository reflects the actual development lifecycle of a Microsoft Fabric data platform, from initial architecture and ingestion through transformation, analytical modeling, and business intelligence.
>
> Visitors are encouraged to revisit this repository to follow the latest implementation progress, development log, and commit history.

---

## 1. Project Overview

The Avalonian Financial Data Platform is an independent data engineering portfolio project designed to demonstrate the implementation of a modern, end-to-end financial analytics platform using Microsoft Fabric.

The project simulates a financial lending environment, integrating customer, loan application, loan portfolio, product, repayment, and transaction data into a centralized analytics platform using the Medallion Architecture.

The objective is to develop a scalable, reliable, and analytics-ready data platform that supports operational reporting, portfolio monitoring, lending performance, and executive decision-making.

This project combines practical industry experience with modern data engineering technologies, focusing on data integration, transformation, data quality, dimensional modeling, and business intelligence.

## 2. Project Objectives

- Implement a modern data platform using Microsoft Fabric.
- Centralize financial datasets within Microsoft OneLake.
- Develop reusable and scalable data ingestion pipelines.
- Implement data quality and validation processes.
- Transform raw data into business-ready datasets.
- Develop dimensional models for financial analytics.
- Enable self-service analytics through Power BI.
- Implement incremental data processing.
- Establish version control and technical documentation.
- Demonstrate the end-to-end data engineering development lifecycle.

## 3. Technology Stack

| Technology | Purpose |
|---|---|
| Microsoft Fabric | Unified data and analytics platform |
| Microsoft OneLake | Centralized data storage |
| Fabric Lakehouse | Raw and transformed data storage |
| Fabric Data Factory | Data ingestion and orchestration |
| Data Pipelines | Data integration and workflow automation |
| Delta Lake | Lakehouse table storage |
| T-SQL | Data validation and analytical modeling |
| Python | Planned data processing and automation |
| PySpark | Planned scalable data transformation |
| Fabric Notebooks | Planned data engineering and transformation |
| Fabric Warehouse | Planned dimensional data modeling |
| Power BI | Planned semantic modeling and reporting |
| DAX | Planned business metrics and calculations |
| Git and GitHub | Version control and documentation |
| Visual Studio Code | Local development artifact management |

## 4. Solution Architecture

The platform follows the Medallion Architecture, organizing data into Bronze, Silver, and Gold layers to support progressive data refinement and analytical consumption.

```mermaid
flowchart TD
    A["Synthetic Financial Source Data"]
    B["Fabric Data Factory - Ingestion"]
    C["Bronze Lakehouse - Raw Delta Tables"]
    D["SQL Data Quality Validation"]
    E["Silver Lakehouse - Cleansed Data"]
    F["Gold Warehouse - Dimensional Models"]
    G["Power BI Semantic Models"]
    H["Financial Analytics Dashboards"]

    A --> B
    B --> C
    C --> D
    D -. Planned .-> E
    E -. Planned .-> F
    F -. Planned .-> G
    G -. Planned .-> H

    style A fill:#DCEAF7,color:#000
    style B fill:#D5F5E3,color:#000
    style C fill:#CD7F32,color:#fff
    style D fill:#D5F5E3,color:#000
    style E fill:#C0C0C0,color:#000
    style F fill:#FFD700,color:#000
    style G fill:#F2C811,color:#000
    style H fill:#DCEAF7,color:#000
```

Solid arrows represent the initial implemented customer ingestion and validation workflow.

Dashed arrows represent planned development.

### Architecture Layers

| Layer | Component | Responsibility | Status |
|---|---|---|---|
| Source | Synthetic CSV datasets | Simulated financial source systems | Completed |
| Ingestion | Fabric Data Factory | Data ingestion and orchestration | Initial implementation |
| Bronze | LH_Bronze | Raw data and Delta tables | Initial implementation |
| Silver | LH_Silver | Data cleansing and transformation | Provisioned |
| Gold | WH_Gold | Dimensional and analytical models | Provisioned |
| Analytics | Power BI | Semantic models and dashboards | Planned |

### Microsoft Fabric Workspace

![Fabric Workspace](docs/screenshots/01_medallion_workspace.png)

## 5. Source Data

The project uses six synthetic financial datasets designed to simulate the operational data of a financial lending organization.

No production or confidential client data is intended to be included.

| Dataset | Business Domain | Description |
|---|---|---|
| customers.csv | Customer Management | Customer master information |
| loan_applications.csv | Lending Operations | Loan application records |
| loans.csv | Loan Portfolio | Loan contract information |
| products.csv | Product Management | Financial product information |
| repayments.csv | Collections | Loan repayment records |
| transactions.csv | Financial Operations | Financial transaction records |

The datasets will support customer analytics, lending performance, portfolio monitoring, repayment analysis, and financial reporting.

Source datasets are available in:

[data/synthetic](data/synthetic)

## 6. Bronze Layer - Data Ingestion

The Bronze layer serves as the raw data storage layer within Microsoft OneLake.

Its primary responsibility is to ingest and preserve source data before applying business transformations.

### Implemented Components

- Bronze Lakehouse: LH_Bronze
- CSV landing area
- Fabric Data Factory pipeline: PL_Bronze_Ingestion
- Copy Data activity: CP_Customers
- Customer CSV ingestion
- Source-to-destination schema mapping
- Raw customer Delta table
- Full-load overwrite strategy
- Successful pipeline execution
- SQL-based data quality validation

### Source and Destination Configuration

| Configuration | Value |
|---|---|
| Source file | customers.csv |
| Source format | Delimited text |
| Source location | Files/landing/financial_source_data |
| Destination table | dbo.raw_customers |
| Destination platform | Fabric Lakehouse |
| Storage format | Delta table |
| Load strategy | Full load / Overwrite |
| Orchestration | Fabric Data Factory |

### Bronze Lakehouse

![Bronze Lakehouse](docs/screenshots/02_bronze_lakehouse.png)

### Data Factory Pipeline

![Ingestion Pipeline](docs/screenshots/03_ingestion_pipeline.png)

### Successful Pipeline Execution

![Pipeline Success](docs/screenshots/04_pipeline_success.png)

### Pipeline Definition

The exported pipeline definition is available here:

[PL_Bronze_Ingestion.json](fabric/pipelines/PL_Bronze_Ingestion.json)

Environment-specific identifiers have been replaced with placeholders for public documentation.

### Planned Bronze Enhancements

- Metadata-driven ingestion
- Parameterized data pipelines
- Dynamic source and destination configuration
- ForEach activity implementation
- Ingestion of remaining financial datasets
- Incremental data ingestion
- Pipeline logging and monitoring
- Error handling and retry mechanisms
- Source-to-target reconciliation

## 7. Data Quality and Validation

SQL-based validation was implemented using the Fabric Lakehouse SQL analytics endpoint.

The objective is to identify potential data quality issues before promoting data to the Silver layer.

### Implemented Validation Rules

- Total customer record count
- Unique customer identifiers
- Duplicate customer identifiers
- Missing customer identifiers
- Missing customer names
- Missing regions
- Invalid or missing registration dates

### Customer Data Quality Results

| Validation Metric | Result |
|---|---:|
| Total records | 1,000 |
| Unique customer IDs | 1,000 |
| Duplicate customer IDs | 0 |
| Missing customer IDs | 0 |
| Missing customer names | 0 |
| Missing regions | 0 |
| Invalid or missing dates | 0 |

The initial customer dataset passed the implemented data quality checks.

These results validate the loaded customer table. Source-to-target reconciliation and automated quality monitoring are planned enhancements.

### Validation Execution Results

![Data Quality Validation](docs/screenshots/05_data_quality_validation.png)

### SQL Validation Script

[DQ_Bronze_Customers.sql](sql/data_quality/DQ_Bronze_Customers.sql)

### Planned Data Quality Enhancements

- Automated validation across all datasets
- Referential integrity checks
- Primary key validation
- Business rule validation
- Source-to-target record reconciliation
- Financial amount reconciliation
- Data quality exception logging
- Data quality monitoring framework

## 8. Silver Layer - Data Transformation

**Status: Provisioned - Transformation implementation planned**

The Silver Lakehouse has been provisioned and will serve as the standardized and curated data layer.

The primary objective is to transform raw source data into reliable, consistent, and business-ready datasets.

### Planned Transformation Processes

- Data cleansing and standardization
- Data type conversion
- Duplicate handling
- Null value treatment
- Date and timestamp standardization
- Financial amount standardization
- Business rule implementation
- Cross-dataset integration
- Referential integrity validation
- PySpark-based transformations
- Curated Delta table development

### Proposed Silver Tables

| Table | Description |
|---|---|
| silver_customers | Cleansed customer records |
| silver_loan_applications | Standardized loan application records |
| silver_loans | Validated loan portfolio records |
| silver_products | Standardized financial products |
| silver_repayments | Cleansed repayment records |
| silver_transactions | Validated financial transactions |

Transformations are planned to be implemented using Fabric Notebooks and PySpark, with SQL-based validation where appropriate.

## 9. Gold Layer - Analytical Data Modeling

**Status: Provisioned - Dimensional modeling planned**

The Gold Warehouse has been provisioned and will serve as the business-facing analytical data layer.

The objective is to develop optimized dimensional models that support financial reporting, operational analytics, and executive dashboards.

### Proposed Dimension Tables

| Dimension | Description |
|---|---|
| DimCustomer | Customer attributes and segmentation |
| DimProduct | Financial product attributes |
| DimDate | Calendar and reporting periods |

### Proposed Fact Tables

| Fact Table | Description |
|---|---|
| FactLoanApplication | Loan application and conversion metrics |
| FactLoan | Loan portfolio and origination metrics |
| FactRepayment | Repayment and collections metrics |
| FactTransaction | Financial transaction metrics |

### Planned Modeling Techniques

- Star schema architecture
- Fact and dimension modeling
- Surrogate key implementation
- Conformed dimensions
- Slowly changing dimensions where applicable
- Incremental data processing
- Analytical SQL views
- Business metric standardization

### Proposed Dimensional Model

```mermaid
flowchart LR
    DC["DimCustomer"]
    DP["DimProduct"]
    DD["DimDate"]

    FLA["FactLoanApplication"]
    FL["FactLoan"]
    FR["FactRepayment"]
    FT["FactTransaction"]

    DC --> FLA
    DC --> FL
    DC --> FR
    DC --> FT

    DP --> FLA
    DP --> FL

    DD --> FLA
    DD --> FL
    DD --> FR
    DD --> FT
```

The proposed model is subject to refinement during implementation based on source data relationships, business requirements, and fact table granularity.

## 10. Planned Financial Analytics

The reporting layer will focus on delivering actionable insights across financial operations and lending performance.

### Lending Performance

- Total loan applications
- Submitted applications
- Approved applications
- Settled loans
- Application conversion rates
- Approval rates
- Settlement rates
- Loan origination amounts

### Portfolio Performance

- Active loan portfolio
- Outstanding loan balances
- Loan portfolio growth
- Product-level performance
- Customer-level exposure
- Portfolio trends

### Collections and Repayment Analytics

- Total repayments
- Repayment performance
- Outstanding balances
- Delinquency and arrears
- Days past due
- Collection performance

### Customer Analytics

- Customer acquisition
- Active customers
- Customer segmentation
- Customer portfolio distribution
- Regional performance

### Executive Reporting

- Month-to-date performance
- Year-to-date performance
- Month-over-month growth
- Year-over-year growth
- Financial performance trends
- Executive business KPIs

The final metric definitions will depend on the available source fields and implemented business rules.

## 11. Power BI and Semantic Modeling

**Status: Planned**

The analytical layer will be integrated with Power BI to deliver interactive dashboards and self-service reporting.

### Planned Implementation

- Fabric semantic models
- Direct Lake connectivity where appropriate
- Star schema relationships
- Centralized DAX measures
- Time intelligence calculations
- Dynamic reporting filters
- Financial performance dashboards
- Portfolio monitoring dashboards
- Collections and repayment dashboards
- Executive reporting

The semantic model will provide a consistent business definition layer across reporting solutions.

## 12. Repository Structure

```text
avalonian-financial-data-platform/
|
|-- data/
|   |-- synthetic/
|       |-- customers.csv
|       |-- loan_applications.csv
|       |-- loans.csv
|       |-- products.csv
|       |-- repayments.csv
|       |-- transactions.csv
|
|-- fabric/
|   |-- pipelines/
|       |-- PL_Bronze_Ingestion.json
|
|-- sql/
|   |-- data_quality/
|       |-- DQ_Bronze_Customers.sql
|
|-- docs/
|   |-- screenshots/
|       |-- 01_medallion_workspace.png
|       |-- 02_bronze_lakehouse.png
|       |-- 03_ingestion_pipeline.png
|       |-- 04_pipeline_success.png
|       |-- 05_data_quality_validation.png
|
|-- .gitignore
|-- README.md
```

Additional directories and development artifacts will be populated as implementation progresses.

## 13. Implementation Roadmap

### Phase 1 - Foundation and Bronze Ingestion

- [x] Microsoft Fabric workspace setup
- [x] Medallion Architecture provisioning
- [x] Synthetic financial source datasets
- [x] Bronze Lakehouse setup
- [x] Silver Lakehouse provisioning
- [x] Gold Warehouse provisioning
- [x] Customer ingestion pipeline
- [x] Customer Delta table
- [x] SQL data quality validation
- [x] GitHub repository setup
- [x] Initial technical documentation
- [ ] Metadata-driven ingestion pipeline
- [ ] Parameterized source configuration
- [ ] Ingestion of remaining financial datasets
- [ ] Source-to-target reconciliation
- [ ] Automated pipeline monitoring

### Phase 2 - Silver Transformation

- [ ] Fabric Notebook development
- [ ] PySpark transformations
- [ ] Data cleansing and standardization
- [ ] Data type conversion
- [ ] Business rule implementation
- [ ] Cross-dataset integration
- [ ] Curated Delta tables
- [ ] Automated data quality checks

### Phase 3 - Gold Modeling

- [ ] Dimensional data model
- [ ] Dimension table development
- [ ] Fact table development
- [ ] Surrogate key implementation
- [ ] Incremental processing
- [ ] Analytical SQL views
- [ ] Financial metric validation

### Phase 4 - Analytics and Reporting

- [ ] Power BI semantic models
- [ ] Direct Lake connectivity assessment
- [ ] DAX business measures
- [ ] Lending performance dashboards
- [ ] Portfolio analytics
- [ ] Collections and repayment analytics
- [ ] Executive reporting

### Phase 5 - Production Readiness

- [ ] Pipeline error handling
- [ ] Automated logging
- [ ] Data quality monitoring
- [ ] Performance optimization
- [ ] Incremental load optimization
- [ ] Deployment automation
- [ ] CI/CD integration
- [ ] Technical documentation refinement

## 14. Version Control and Reproducibility

Development and execution take place within Microsoft Fabric.

Selected implementation artifacts are manually exported and maintained in GitHub using Visual Studio Code.

This approach provides visibility into the development lifecycle while maintaining a separate repository for source code, technical documentation, and implementation evidence.

### Version Control Practices

- Incremental Git commits
- Descriptive commit messages
- Organized repository structure
- Technical documentation
- Development milestone tracking
- Environment-specific configuration sanitization

### Reproducing the Implementation

To reproduce the initial customer ingestion workflow:

1. Create a Microsoft Fabric workspace with an eligible capacity.
2. Create the Bronze Lakehouse named LH_Bronze.
3. Upload customers.csv into the landing directory.
4. Create a Fabric Data Factory pipeline.
5. Configure the Copy Data activity using the published pipeline definition as a reference.
6. Replace environment-specific identifiers with the appropriate workspace and Lakehouse references.
7. Execute the pipeline to populate the raw customer Delta table.
8. Open the Lakehouse SQL analytics endpoint.
9. Execute the published SQL data quality validation script.
10. Review the validation results.

### Current Limitations

- The repository is a reference implementation rather than an automated deployment package.
- Native Fabric-to-GitHub synchronization is not currently configured.
- Environment-specific identifiers require configuration before deployment.
- Only the initial customer ingestion and validation workflow has been implemented.
- Silver transformations, Gold modeling, and reporting components are under planned development.


## 15. Development Log

This development log documents the actual implementation
timeline of the Microsoft Fabric Financial Data Platform,
from initial architecture setup to incremental development,
validation, and technical documentation.

The project is actively maintained, with daily development
updates planned as new implementation milestones are completed.

### December 2026

| Date | Development Update | Status |
|---|---|---|
| 2026-12-15 | Microsoft Fabric workspace setup | Completed |
| 2026-12-15 | Medallion Architecture provisioning | Completed |
| 2026-12-15 | Bronze Lakehouse (LH_Bronze) setup | Completed |
| 2026-12-15 | Silver Lakehouse (LH_Silver) provisioning | Completed |
| 2026-12-15 | Gold Warehouse (WH_Gold) provisioning | Completed |
| 2026-12-15 | Six synthetic financial datasets prepared | Completed |
| 2026-12-15 | Source datasets uploaded to OneLake landing area | Completed |
| 2026-12-17 | Bronze customer ingestion pipeline implemented | Completed |
| 2026-12-17 | Source-to-destination schema mapping configured | Completed |
| 2026-12-17 | Pipeline troubleshooting and source path correction | Completed |
| 2026-12-17 | Successful customer CSV ingestion into Delta table | Completed |
| 2026-12-17 | SQL data quality validation developed and executed | Completed |
| 2026-12-17 | Validation of 1,000 customer records with zero detected quality issues | Completed |
| 2026-12-29 | GitHub repository and local development environment configured | Completed |
| 2026-12-29 | Microsoft Fabric architecture documented | Completed |
| 2026-12-29 | Bronze ingestion pipeline JSON exported | Completed |
| 2026-12-29 | Pipeline JSON syntax validation | Completed |
| 2026-12-29 | Environment-specific identifier sanitization | Initial review |
| 2026-12-29 | SQL validation script and synthetic datasets added to GitHub | Completed |
| 2026-12-29 | Implementation screenshots and execution evidence documented | Completed |
| 2026-12-29 | Initial technical README and development roadmap published | Completed |
| 2026-12-29 | Initial GitHub portfolio release | Completed |

### Upcoming Development

| Milestone | Status |
|---|---|
| Metadata-driven ingestion pipeline | Planned |
| Dynamic source and destination configuration | Planned |
| Ingestion of remaining financial datasets | Planned |
| Automated Bronze data quality validation | Planned |
| Silver Lakehouse PySpark transformations | Planned |
| Gold Warehouse dimensional modeling | Planned |
| Power BI semantic model development | Planned |
| Financial analytics dashboards | Planned |
| Incremental data processing | Planned |
| Pipeline monitoring and optimization | Planned |
| CI/CD and deployment automation | Planned |

This development log will be continuously updated to reflect
actual implementation progress, technical challenges,
architecture decisions, and completed milestones.

Detailed changes and incremental improvements will also
be reflected in the GitHub commit history.


## 16. About the Developer

### Ria Orolfo Vergara

**Business Intelligence & Data Engineering Professional**

I am a Business Intelligence and Data Engineering professional with seven years of industry experience delivering data solutions across e-commerce, enterprise operations, and financial services.

My career began in reporting and analytics, progressing into data warehouse modernization, business intelligence development, technical leadership, and modern cloud-based data engineering.

My professional background includes data integration, ETL/ELT development, data warehouse modernization, semantic modeling, report migration, performance optimization, and technical team leadership.

I have worked with local and international organizations, including US and Australian clients, delivering data solutions that support operational reporting, financial analytics, and executive decision-making.

My recent professional experience includes modernizing financial reporting solutions, migrating legacy reporting platforms, developing data transformation models, and working with modern cloud-based data platforms.

### Core Technical Expertise

| Area | Technologies and Skills |
|---|---|
| Data Engineering | ETL/ELT, data ingestion, data transformation, pipeline development |
| Microsoft Fabric | OneLake, Lakehouse, Warehouse, Data Factory, semantic models |
| Cloud Platforms | Microsoft Azure, Azure Data Factory, Azure Blob Storage |
| Data Platforms | Snowflake, Databricks, SQL Server |
| Data Transformation | dbt, SQL, Power Query |
| Programming | SQL, Python, PySpark |
| Data Architecture | Medallion Architecture, data warehousing, dimensional modeling |
| Business Intelligence | Power BI, Tableau, SSRS |
| Analytical Modeling | DAX, semantic models, star schema |
| Version Control | Git, GitHub, Visual Studio Code |
| Leadership | Technical team leadership, stakeholder management, BI solution delivery |

### Purpose of This Portfolio

This independent portfolio demonstrates my hands-on technical capabilities in designing and implementing modern data platforms using Microsoft Fabric.

It combines my professional experience with continuous technical development, focusing on scalable data engineering practices, financial data architecture, data quality, and business analytics.

Rather than presenting only a completed solution, this repository documents the actual implementation journey, including architecture decisions, development processes, validation results, technical challenges, and incremental improvements.

I intend to update this repository daily to document my progress, demonstrate practical implementations, and showcase the evolution of an end-to-end data engineering solution.

Each implementation milestone will be supported by relevant source code, technical documentation, validation results, and execution evidence.

---

**Designed and developed by Ria Orolfo Vergara**

Business Intelligence | Data Engineering | Microsoft Fabric
