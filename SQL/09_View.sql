CREATE OR REPLACE VIEW vw_production_quality_summary AS
SELECT
    production_date,
    production_line,
    shift,
    product,
    batch_id,
    SUM(planned_units) AS planned_units,
    SUM(produced_units) AS produced_units,
    SUM(good_units) AS good_units,
    SUM(rejected_units) AS rejected_units,
    SUM(downtime_minutes) AS downtime_minutes,
    ROUND(
        100.0 * SUM(rejected_units) /
        NULLIF(SUM(produced_units), 0), 2
    ) AS rejection_rate_percentage,
    ROUND(
        100.0 * SUM(good_units) /
        NULLIF(SUM(produced_units), 0), 2
    ) AS ftr_percentage
FROM production_quality
GROUP BY
    production_date,
    production_line,
    shift,
    product,
    batch_id;
    
SELECT *
FROM vw_production_quality_summary
LIMIT 20;