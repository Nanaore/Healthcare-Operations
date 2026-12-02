-- Healthcare Operations Analysis
-- Reproducible query set based on the project documentation and uploaded SQL seed data.
-- The accompanying seed script labels its 500-row sample data synthetic (CC0-1.0).
-- MySQL 8+ syntax.

CREATE DATABASE IF NOT EXISTS healthcare_operations;
USE healthcare_operations;

-- Load SQL/patient_visits_dataset.sql into this database before running these queries.

-- 1. Explore the row count, distinct patients, and date range.
SELECT COUNT(*) AS total_records,
       COUNT(DISTINCT patient_id) AS distinct_patients,
       MIN(DATE(visit_date)) AS earliest_visit,
       MAX(DATE(visit_date)) AS latest_visit
FROM patient_visits;

-- 2. Check missing visit reasons and duplicate record IDs.
SELECT COUNT(*) AS missing_visit_reasons
FROM patient_visits
WHERE visit_reason IS NULL;

SELECT id, COUNT(*) AS id_count
FROM patient_visits
GROUP BY id
HAVING COUNT(*) > 1;

-- 3. Create a cleaned view that preserves all records and labels missing reasons.
CREATE OR REPLACE VIEW patient_visits_cleaned AS
SELECT id,
       patient_id,
       visit_date,
       diagnosis,
       medication,
       insurance_provider,
       COALESCE(visit_reason, 'Unknown') AS visit_reason
FROM patient_visits;

-- 4. Count records by diagnosis.
SELECT diagnosis, COUNT(*) AS record_count
FROM patient_visits_cleaned
GROUP BY diagnosis
ORDER BY record_count DESC, diagnosis;

-- 5. Count medication entries by medication.
SELECT medication, COUNT(*) AS record_count
FROM patient_visits_cleaned
GROUP BY medication
ORDER BY record_count DESC, medication;

-- 6. Count records by insurance provider.
SELECT insurance_provider, COUNT(*) AS record_count
FROM patient_visits_cleaned
GROUP BY insurance_provider
ORDER BY record_count DESC, insurance_provider;

-- 7. Compare annual visit totals.
SELECT YEAR(visit_date) AS visit_year, COUNT(*) AS visit_count
FROM patient_visits_cleaned
GROUP BY YEAR(visit_date)
ORDER BY visit_year;

-- 8. Aggregate monthly visits across both years, ordered by calendar month.
SELECT MONTH(visit_date) AS month_number,
       MONTHNAME(visit_date) AS month_name,
       COUNT(*) AS visit_count
FROM patient_visits_cleaned
GROUP BY MONTH(visit_date), MONTHNAME(visit_date)
ORDER BY month_number;
