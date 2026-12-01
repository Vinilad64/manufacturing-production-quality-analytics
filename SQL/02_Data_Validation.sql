USE manufacturing_quality;

-- 1. Total records
SELECT COUNT(*) AS total_records
FROM production_quality;

-- 2. Check table columns
DESCRIBE production_quality;

-- 3. Check duplicate record IDs
SELECT record_id, COUNT(*) AS duplicate_count
FROM production_quality
GROUP BY record_id
HAVING COUNT(*) > 1;

-- 4. Check missing values
SELECT
    SUM(record_id IS NULL) AS missing_record_id,
    SUM(production_date IS NULL) AS missing_date,
    SUM(production_line IS NULL) AS missing_line,
    SUM(shift IS NULL) AS missing_shift,
    SUM(product IS NULL) AS missing_product,
    SUM(batch_id IS NULL) AS missing_batch,
    SUM(planned_units IS NULL) AS missing_planned,
    SUM(produced_units IS NULL) AS missing_produced,
    SUM(good_units IS NULL) AS missing_good,
    SUM(rejected_units IS NULL) AS missing_rejected,
    SUM(downtime_minutes IS NULL) AS missing_downtime,
    SUM(primary_defect_type IS NULL) AS missing_defect
FROM production_quality;

-- 5. Validate production quantities
SELECT COUNT(*) AS invalid_quantity_records
FROM production_quality
WHERE produced_units <> good_units + rejected_units;

-- 6. Check negative quantities
SELECT *
FROM production_quality
WHERE planned_units < 0
   OR produced_units < 0
   OR good_units < 0
   OR rejected_units < 0
   OR downtime_minutes < 0;

-- 7. Check invalid dates
SELECT production_date
FROM production_quality
WHERE STR_TO_DATE(production_date, '%d-%m-%Y') IS NULL;

-- 8. Dataset date range
SELECT
    MIN(STR_TO_DATE(production_date, '%d-%m-%Y')) AS earliest_date,
    MAX(STR_TO_DATE(production_date, '%d-%m-%Y')) AS latest_date
FROM production_quality;