# Databricks Demo Repository

## Repository Structure

```
Databricks_demo/
├── notebooks/
│   └── DQ_invoiceDate_before_BillDate.py
├── pipelines/
│   └── customer_lakeflow_Test/
│       └── my_transformation.sql
└── README.md
```

## Assets

### Data Quality Notebook: DQ_invoiceDate_before_BillDate

**Purpose:** Implements data quality rules for telco billing invoice validation.

**Rule:** Invoice date cannot be prior to billing period start date.

**Features:**
- Creates quarantine table for failed records
- Identifies violations where `invoice_date < billing_period_start`
- Inserts failed records with DQ metadata (rule name, failure reason, timestamp)
- Displays summary report with failed records and account-level breakdown

**Tables:**
- Source: `telco_billing_silver.core.invoice`
- Quarantine: `telco_billing_silver.core.invoice_dq_quarantine`

### Lakeflow Pipeline: customer_lakeflow_Test

**Purpose:** Streaming data pipeline for customer data processing.

**Pipeline Details:**
- **Catalog:** telco_billing_silver
- **Schema:** core
- **Type:** Lakeflow Spark Declarative Pipeline

**Datasets:**
- `customer_dtl` - Streaming table that incrementally processes customer records

**Transformation:** `my_transformation.sql`
```sql
CREATE STREAMING TABLE Customer_DTL AS
SELECT customer_id AS custid 
FROM STREAM(telco_billing_silver.core.customer)
```

## Telco Billing Silver Schema Tables

**Catalog:** telco_billing_silver  
**Schema:** core

  - account
  - customer
  - customer_dtl
  - invoice
  - invoice_dq_quarantine
  - invoice_line_item
  - network_element
  - payment
  - product_catalog
  - rated_usage
  - service_subscription
  - usage_cdr

## Sync Instructions

### Initial Setup
```bash
# Clone this repository
git clone <your-repo-url>
cd Databricks_demo
```

### Syncing Changes from Databricks

1. Run the sync notebook in Databricks: `/Users/harish.subramanian27@gmail.com/Sync_to_Git`
2. Navigate to this repository folder: `/Workspace/Repos/harish.subramanian27@gmail.com/Databricks_demo/`
3. Commit and push changes:

```bash
git add .
git commit -m "Sync from Databricks workspace"
git push origin main
```

### Deploying to Databricks

1. Pull latest changes from Git
2. Import notebooks from `notebooks/` folder
3. Create/update pipeline from `pipelines/customer_lakeflow_Test/` files

## Data Quality Rules

### Invoice Validation Rules
- ✓ Invoice date must not be before billing period start
- Future: Add more validation rules as needed

## Pipeline Architecture

### Customer Data Flow
```
telco_billing_silver.core.customer (source)
  ↓ STREAM()
  ↓ Incremental processing
  ↓
telco_billing_silver.core.customer_dtl (streaming table)
```

## Contact

**Owner:** harish.subramanian27@gmail.com  
**Last Updated:** 2026-07-30
