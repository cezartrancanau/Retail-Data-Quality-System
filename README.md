<div align="center">

## Retail Analytics · Data Quality · Forecasting & Decision Intelligence

**An enterprise-grade decision-support system built with Microsoft Excel and MySQL , transforming 293,396 source records into validated insights through complex formulas, KPI modeling, Actual vs Target analysis, interactive dashboards, PivotTables, PivotCharts, slicers, 50 SQL queries and statistically evaluated forecasting — all automated.**

</div>

<div align="center">

## Project gallery

### Executive Dashboard

<img src="img/executive_dashboard.png" width="95%">

### Data Quality Dashboard

<img src="img/data_quality_dashboard.png" width="95%">

### Sales Performance

<img src="img/sales_performance.png" width="95%">

### Exception Explorer

<img src="img/exception_explorer.png" width="95%">

### Calculation Engine

<img src="img/calculation_engine.png" width="95%">

</div>

<div align="center">

### Chart Data

<img src="img/chart_data.png" alt="Inventory and Supply dashboard" width="95%">

### Inventory & Supply

<img src="img/inventory_supply.png" alt="Customer and Channel dashboard" width="95%">

### Customer & Channel

<img src="img/customer_channel.png" alt="Category and Margin dashboard" width="95%">

### Category & Margin

<img src="img/category_margin.png" alt="Detailed Pivot Analysis" width="95%">

### Pivot Analysis

<img src="img/pivot_analysis.png" alt="Data-quality Exception Explorer" width="95%">

</div>
</details>

<div align="center">

**This project demonstrates various skills such as: data validation, KPI engineering, dashboard design, forecasting, SQL and business communication.**

</div>

---

## Business impact

Retail Data Quality System transforms two years of multi-table retail data into an auditable management system. It does more than visualize results: it validates the underlying data, reconciles source loads, explains exceptions, compares Actual vs Target, and produces a statistically evaluated 2026 forecast.

- Identifies **21.4% YoY Net Sales growth**, from **RON 23.70M to RON 28.77M**.
- Monitors **RON 52.47M Net Sales** and **RON 12.32M Gross Profit** across stores, categories, channels and customers.
- Executes **20 data-quality rules** across seven dimensions and reports a **99.72% weighted DQ score**.
- Surfaces **638 failed record checks**, including **64 critical exceptions**, with ownership and remediation tracking.
- Evaluates forecast reliability using **MAPE, Bias, R², MAE and RMSE** instead of presenting an untested projection.

## Project at a glance

| Area | Portfolio evidence |
|---|---|
| Scale | 100,000 transactions · 293,396 total source rows · 2024–2025 |
| Business analysis | Sales, profit, targets, customers, channels, inventory, suppliers and categories |
| Data quality | 20 executable rules · 7 DQ dimensions · severity-based exception management |
| Interactivity | 4 native PivotTables · 5 slicers · dropdown controls · 29 business charts |
| Forecasting | Linear trend · rolling averages · seasonal indices · 95% planning range |
| Technology | Excel 2021 · MySQL 8 · formula-driven · no VBA |

## Key metrics

| Commercial performance | Data quality & forecasting |
|---|---|
| **RON 52.47M** Net Sales | **99.72%** weighted DQ score |
| **RON 12.32M** Gross Profit | **638** failed record checks |
| **21.4%** YoY Net Sales growth | **64** critical exceptions |
| **RON 23.70M → RON 28.77M** | **4.5%** forecast MAPE |
| **100,000** transactions | **0.1%** Bias · **0.782** R² |
| Actual vs Target scorecards | **RON 97K** MAE · **RON 119K** RMSE |

## Business questions answered

- Which stores, regions, categories and channels drive growth and margin?
- Where is performance above or below target, and by how much?
- Which inventory items are at stockout risk and which suppliers require attention?
- Which customer segments and loyalty tiers contribute the most value?
- Which data-quality rules fail most often, how severe are they and who owns remediation?
- Is the 2026 forecast accurate enough for planning, and what is its uncertainty range?

## Excel engineering

- **Lookups and mappings:** `XLOOKUP`, `INDEX`, `MATCH`
- **Multi-criteria KPIs:** `SUMIFS`, `COUNTIFS`, `AVERAGEIFS`
- **Business-rule logic:** `IF`, `IFS`, `AND`, `OR`, `IFERROR`
- **Forecast diagnostics:** `SUMPRODUCT`, `ABS`, `SQRT`
- **Planning model:** `FORECAST.LINEAR`, three-month rolling averages, seasonal indices and 95% ranges
- **Interactive analysis:** PivotTables, PivotCharts, slicers and data-validation dropdowns
- **Presentation:** conditional formatting, data bars, variance indicators and dynamic chart ranges
- **Architecture:** structured tables, named controls and traceable cross-sheet calculations

## Workbook architecture

| Layer | Worksheets | Purpose |
|---|---|---|
| Governance | Controls · QA Checks · Rule Catalog · Exception Explorer | Data contract, reconciliation, validation and remediation |
| Calculation | Calculation Engine · Chart Data · Pivot Source | Centralized measures and presentation-ready datasets |
| Executive reporting | Executive Dashboard · Sales Performance · Data Quality Dashboard | Management KPIs, targets, trends and risks |
| Business analysis | Inventory & Supply · Customer & Channel · Category & Margin | Operational and commercial drill-downs |
| Planning | Trend & Forecast · Pivot Analysis | Forecasting, PivotTables, PivotCharts and slicer-led exploration |

## Key analytical insights

- Net Sales increased by **RON 5.07M** year over year, confirming strong commercial momentum.
- The **99.72% DQ score** indicates high overall reliability, while the critical-exception queue prevents the aggregate score from hiding material risks.
- Forecast error is controlled at **4.5% MAPE**, with near-zero **0.1% Bias**, indicating limited systematic over- or under-forecasting.
- **R² of 0.782** shows that the trend model explains a meaningful share of observed sales variation while seasonal indices capture recurring monthly effects.
- The paired use of business KPIs and QA controls makes every reported result traceable back to validated source data.

## Why this project stands out

- Combines **business intelligence, data governance and forecasting** in one coherent deliverable.
- Separates source controls, calculation logic and presentation layers for auditability.
- Uses a frozen data contract and reconciliation checks to protect metric consistency.
- Measures forecast accuracy with five diagnostics and communicates uncertainty through a 95% planning range.
- Demonstrates both spreadsheet engineering and relational SQL analysis.
- Remains fully compatible with **Excel 2021** and requires **no macros**.

> **Dataset note:** The Excel workbook analyzes the complete dataset. The MySQL `insert_data.sql` file contains a compact, relationally consistent portfolio sample of up to 100 rows per table so the SQL layer remains easy to review and run.
