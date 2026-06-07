# Deployment Guide

## Development Environment

Workspace:
Manufacturing_Fabric_Dev

Artifacts:
- Lakehouse
- Pipeline
- Notebooks
- Semantic Model
- Power BI Report

---

## Test Environment

Workspace:
Manufacturing_Fabric_Test

Validation Steps:

1. Run Data Pipeline
2. Execute Bronze to Silver Notebook
3. Execute Silver to Gold Notebook
4. Execute ML Prediction Notebook
5. Refresh Semantic Model
6. Validate Power BI Report

---

## Production Environment

Workspace:
Manufacturing_Fabric_Prod

Validation Steps:

1. Verify Data Pipeline Execution
2. Verify Gold Layer Data
3. Verify ML Predictions
4. Refresh Semantic Model
5. Validate Business KPIs

---

## Version Control

Repository:

Manufacturing-Analytics-report-version-control

Tracked Components:

- SQL Scripts
- Notebooks
- PBIP Files
- Documentation