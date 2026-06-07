                         MANUFACTURING ANALYTICS PLATFORM

┌─────────────────────┐
│     SQL Server      │
│ Manufacturing DB    │
└──────────┬──────────┘
           │
           ▼
┌─────────────────────┐
│ Fabric Data Pipeline│
└──────────┬──────────┘
           │
           ▼
┌─────────────────────┐
│ Bronze Layer        │
│ Raw Manufacturing   │
└──────────┬──────────┘
           │
           ▼
┌─────────────────────┐
│ Silver Layer        │
│ Cleaned Data        │
└──────────┬──────────┘
           │
           ▼
┌─────────────────────┐
│ Gold Layer          │
│ Analytics Tables    │
└───────┬───────┬─────┘
        │       │
        │       ▼
        │  ┌─────────────────┐
        │  │ ML Prediction   │
        │  │ Random Forest   │
        │  └────────┬────────┘
        │           │
        └───────────┘
                    ▼
┌─────────────────────┐
│ Semantic Model      │
│ Direct Lake         │
└──────────┬──────────┘
           │
           ▼
┌─────────────────────┐
│ Power BI Report     │
│ Manufacturing KPIs  │
└─────────────────────┘


ENVIRONMENTS

Development
      ↓
Test
      ↓
Production


VERSION CONTROL

GitHub Repository
      │
      ├── SQL Scripts
      ├── Fabric Notebooks
      ├── PBIP Files
      └── Documentation