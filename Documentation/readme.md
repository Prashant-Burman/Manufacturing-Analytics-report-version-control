# Manufacturing Analytics Platform

## Project Overview

This project demonstrates an end-to-end Manufacturing Analytics solution built using Microsoft Fabric and Power BI.

The solution follows Medallion Architecture (Bronze, Silver, Gold) to ingest manufacturing data from SQL Server, perform data cleansing and transformations, generate Machine Learning-based failure predictions, and provide business insights through Power BI Direct Lake reporting.

## Technologies Used

- Microsoft Fabric
- Lakehouse
- OneLake
- Data Pipelines
- PySpark
- SQL Server
- Machine Learning (Random Forest)
- Power BI
- Direct Lake
- DAX
- GitHub
- Deployment Pipelines

## Architecture

SQL Server → Fabric Pipeline → Bronze → Silver → Gold → ML Prediction → Semantic Model → Power BI

## Environments

- Development
- Test
- Production

## Key Features

- Data Ingestion from SQL Server
- Data Cleansing & Transformation
- Medallion Architecture
- Machine Failure Risk Prediction
- Direct Lake Reporting
- GitHub Version Control
- Deployment Pipelines