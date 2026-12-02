# Healthcare Operations Analysis

![Portfolio](https://img.shields.io/badge/PORTFOLIO-DATA%20ANALYTICS-12304A?style=for-the-badge)
![SQL](https://img.shields.io/badge/SQL-MYSQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![Excel](https://img.shields.io/badge/MICROSOFT%20EXCEL-DASHBOARD-217346?style=for-the-badge&logo=microsoftexcel&logoColor=white)
![Healthcare](https://img.shields.io/badge/DOMAIN-HEALTHCARE%20OPERATIONS-18A999?style=for-the-badge)

A SQL and Excel portfolio project exploring 500 patient-visit records, their diagnosis and medication entries, insurance-provider mix, and activity over time. SQL was used to inspect and clean the data and calculate grouped counts; Excel was used for PivotTable summaries, visualisation, and an operations dashboard.

> **Dataset note:** The uploaded SQL seed file explicitly identifies the data as a synthetic sample and specifies a CC0-1.0 license. The counts describe this sample dataset, not real patients or real-world clinical prevalence.

## Table of Contents

- [Project Overview](#project-overview)
- [Objectives](#objectives)
- [Dataset](#dataset)
- [Data Cleaning](#data-cleaning)
- [Analysis](#analysis)
- [Pivot Tables](#pivot-tables)
- [Dashboard](#dashboard)
- [Key Insights](#key-insights)
- [Recommendations](#recommendations)
- [Tools Used](#tools-used)
- [Conclusion](#conclusion)

## Project Overview

This project follows a data-analytics workflow from SQL exploration and quality checks to Excel summaries and a dashboard. It examines the `patient_visits` table to describe visit activity, frequent diagnoses and medication entries, and records by insurance provider. The results are presented as descriptive summaries for operational review.

The complete project narrative is available in [From SQL Queries to an Excel Dashboard](https://medium.com/@nanaoredola/from-sql-queries-to-an-excel-dashboard-bc4a5eb4ee0a). The uploaded [project presentation](Presentation/Healthcare_Operations_Analysis_Presentation.pptx) provides a slide-format summary.

## Objectives

The analysis set out to answer these questions:

- How many records and distinct patients are represented?
- What is the date range of the records?
- Which diagnoses and medication entries occur most frequently?
- Which insurance providers are most represented?
- How are visits distributed across months?
- How do the annual visit totals for 2022 and 2023 compare?

## Dataset

The uploaded [MySQL seed script](SQL/patient_visits_dataset.sql) creates and populates `patient_visits` with 500 records. Its header describes the sample data as synthetic, deterministic, and CC0-1.0. The records span **1 January 2022 to 29 December 2023** and contain seven fields:

| Field | Role in the analysis |
|---|---|
| `id` | Visit-record identifier, checked for duplicates |
| `patient_id` | Patient identifier, used for a distinct-patient count |
| `visit_date` | Date and time of the visit record |
| `diagnosis` | Recorded diagnosis category |
| `medication` | Medication entry |
| `insurance_provider` | Insurance-provider category |
| `visit_reason` | Descriptive text field with missing values |

The repository includes the full synthetic SQL seed data so the results can be reproduced. It contains no real patient records. The [rebuilt Excel project workbook](Healthcare_Operations_Analysis.xlsx) includes the raw and cleaned rows, summary tables, and an Excel dashboard. It is a reproduction built from the uploaded SQL seed data and project documentation, not the original workbook file used for the Medium article.

## Data Cleaning

The documented quality checks and cleaning process were:

1. Inspect the `patient_visits` table, its fields, and records.
2. Count missing values in `visit_reason`. The supplied data contains **47 NULL values** in this field.
3. Replace missing `visit_reason` values with `Unknown` in the cleaned analysis while retaining the records. The companion workbook preserves the original values on `Raw Data` and applies this change on `Cleaned Data`.
4. Check `id` for duplicates using `GROUP BY id HAVING COUNT(*) > 1`. The check returns no duplicate IDs.
5. Check the earliest and latest visit dates to confirm the analysis period.

Reproducible MySQL statements are in [`SQL/analysis_queries.sql`](SQL/analysis_queries.sql). The file is a documented query set for this repository, based on the uploaded dataset and article workflow.

## Analysis

The analysis groups and counts records by diagnosis, medication, insurance provider, year, and month. The monthly totals combine the two years. The Excel dashboard and the original project charts are included for illustration.

### Diagnosis frequency

| Diagnosis | Records | Share of 500 |
|---|---:|---:|
| Flu | 176 | 35.2% |
| Hypertension | 114 | 22.8% |
| Diabetes | 101 | 20.2% |
| Infection | 60 | 12.0% |
| Allergy | 49 | 9.8% |

![Diagnosis PivotTable summary from the project](Images/pivot_diagnosis.png)

### Medication frequency

| Medication entry | Records | Share of 500 |
|---|---:|---:|
| Ibuprofen | 145 | 29.0% |
| Metformin | 132 | 26.4% |
| Lisinopril | 109 | 21.8% |
| Antibiotic | 59 | 11.8% |
| Antihistamine | 55 | 11.0% |

![Medication PivotTable summary from the project](Images/pivot_medication.png)

### Insurance-provider distribution

| Insurance provider | Records | Share of 500 |
|---|---:|---:|
| Aetna | 151 | 30.2% |
| Blue Cross | 126 | 25.2% |
| Cigna | 95 | 19.0% |
| United Healthcare | 82 | 16.4% |
| Medicare | 46 | 9.2% |

![Insurance-provider PivotTable summary from the project](Images/pivot_insurance_provider.png)

### Visits over time

The monthly totals are aggregated across 2022 and 2023. May has the highest count at **48** visits; January has the lowest at **31**. The annual totals are **255** visits in 2022 and **245** in 2023, a difference of 10 visits (approximately **3.9% fewer** in 2023 compared with 2022).

![Monthly visits PivotTable summary from the project](Images/pivot_monthly_visits.png)

![Annual comparison from the project](Images/pivot_annual_visits.png)

## Pivot Tables

The project summarises record counts by diagnosis, medication, insurance provider, year, and month. In Excel, the category counts are shown as PivotTable summaries; the corresponding original project summary images are included in `Images/`. For example, the diagnosis view uses diagnosis as the row label and count of `id` as the value. The monthly view groups visit dates by month and aggregates both years.

The rebuilt workbook contains transparent, formatted summary tables calculated from the supplied SQL dataset. They reproduce the same groupings and counts, while remaining clearly identified as summary tables rather than embedded Excel PivotTable objects.

## Dashboard

The original project dashboard brings the headline measures and charts together, including total visits, total patients, medication-category count, monthly visits, diagnosis distribution, medication frequency, annual comparison, and insurance-provider frequency.

![Original Healthcare Operations Excel dashboard screenshot](Images/dashboard_screenshot.png)

The project KPI image is also available separately:

![Healthcare Operations dashboard KPIs](Images/dashboard_kpis.png)

Open the [rebuilt Excel project workbook](Healthcare_Operations_Analysis.xlsx) for a dashboard with five charts and dedicated `Raw Data`, `Cleaned Data`, and `Pivot Tables` worksheets. Its `Start Here` worksheet explains the data source, transformation, and workbook provenance.

## Key Insights

- **Flu is the most frequent recorded diagnosis:** 176 of 500 records (35.2%). Hypertension accounts for 114 records (22.8%) and Diabetes for 101 (20.2%).
- **Ibuprofen is the most frequent medication entry:** 145 records (29.0%), followed by Metformin (132) and Lisinopril (109).
- **Aetna is the most represented insurance provider:** 151 records (30.2%); Blue Cross follows with 126 (25.2%). These are record counts, not measures of reimbursement or claim-approval performance.
- **Monthly totals vary:** May is highest at 48 and January lowest at 31 when months are aggregated across both years. This aggregate does not establish a seasonal pattern.
- **The annual visit total is lower in 2023:** 245 compared with 255 in 2022, a decrease of 10 visits (approximately 3.9%). The dataset does not identify the cause.

## Recommendations

These recommendations identify areas for follow-up; the counts alone do not prove what operational changes are required:

1. Review staffing and supply planning in light of frequently recorded diagnoses, including Flu, with clinical-team input and additional operational context.
2. Use medication-entry frequencies as one input to stock-planning discussions, alongside prescribing protocols, patient-specific needs, lead times, and actual usage.
3. Review administrative workload across insurance providers. Claims and reimbursement data would be needed to assess payment performance.
4. Investigate the lower recorded visit total in 2023 by checking service availability, operational changes, and data completeness before attributing a cause.

## Tools Used

- **MySQL** for table exploration, data-quality checks, date grouping, and record aggregation. The data seed and reproducible query set are in [`SQL/`](SQL/).
- **Microsoft Excel** for PivotTable summaries, KPI cards, charts, and the dashboard.
- **PowerPoint** for the project presentation included in [`Presentation/`](Presentation/).

## Conclusion

This project demonstrates a SQL-to-Excel workflow using a reproducible 500-row synthetic dataset. It covers missing-value handling, duplicate checks, category and time-based summaries, PivotTable views, and dashboard communication. The results are descriptive: they support questions for further operational review but do not establish clinical prevalence, prescribing guidance, insurer performance, or the reasons visit counts changed.
