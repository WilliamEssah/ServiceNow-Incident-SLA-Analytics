# ServiceNow Incident Management & SLA Analytics

An end-to-end IT Service Management (ITSM) data analytics pipeline and interactive business intelligence dashboard built with **Python**, **MySQL**, and **Tableau**. Raw ServiceNow incident event logs are transformed into a deduplicated ticket-level warehouse (`wessahdb.incident_summary`) to evaluate SLA compliance, resolution bottlenecks, ticket reassignments/reopens, and priority-level service desk performance.

![ServiceNow Incident Management & SLA Dashboard](images/dashboard_overview.png)

---

## Business Problem & Objectives
Raw ServiceNow audit logs record multiple state changes across an incident's lifecycle rather than one row per ticket, making it difficult to measure true ticket performance directly from raw exports. The objectives of this project are to:
1. **Deduplicate & Engineer Lifecycle Metrics:** Consolidate raw event logs (`incident_event_log.csv`) into **24,918 unique tickets** across **32 cleaned columns**—including engineered `resolution_hours`, timestamps, operational flags, and `closed_code`.
2. **Warehouse & Query Operational KPIs:** Load structured incident records into a relational MySQL database (`wessahdb.incident_summary`) and execute numbered SQL queries (`1` through `5` in `sql/operational_kpis.sql`) to audit SLA adherence, resolution durations, reassignments/reopens, and top categories.
3. **Deliver Interactive Executive Reporting:** Build a four-quadrant Tableau dashboard (`tableau/servicenow_incident_dashboard.twbx`) enabling cross-filtered exploration across SLA outcomes, priority tiers, and high-volume incident categories.

---

## Tech Stack & Tools
* **Data Processing & ETL:** Python 3 (`Pandas`, `NumPy`, `SQLAlchemy`, `PyMySQL`) in Jupyter Notebook
* **Relational Database & SQL:** MySQL Server 8.0 (`wessahdb.incident_summary`)
* **Data Visualization & BI:** Tableau (`servicenow_incident_dashboard.twbx`), `Matplotlib`, and `Seaborn`
* **Version Control & Security:** Git, GitHub, and environment variables for database connections (no credentials hardcoded in code or repository files)

---

## Project Architecture & Workflow

```text
Raw ServiceNow Event Log (incident_event_log.csv)
       │
       ▼
Python ETL & Feature Engineering (Deduplication + resolution_hours)
       │
       ├──► Clean Dataset Checkpoint (data/clean_incident_summary.csv — 24,918 rows, 32 cols)
       ├──► MySQL Table (wessahdb.incident_summary)
       │         │
       │         └──► Numbered KPI Queries (sql/operational_kpis.sql — Queries 1 to 5)
       │
       ├──► Static Python Charts (images/priority_performance.png, images/top_categories.png)
       └──► Interactive Tableau Dashboard (tableau/servicenow_incident_dashboard.twbx)
                 └──► Exported Dashboard Preview (images/dashboard_overview.png)
```

## Visual Previews

| Priority Resolution Performance | Top Incident Categories |
| :---: | :---: |
| ![Priority Resolution Performance](images/priority_performance.png) | ![Top Incident Categories](images/top_categories.png) |
