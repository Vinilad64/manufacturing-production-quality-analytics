USE manufacturing_quality;

-- Downtime by production line
SELECT
    production_line,

    ROUND(SUM(downtime_minutes) / 60, 2)
        AS downtime_hours,

    ROUND(AVG(downtime_minutes), 2)
        AS average_downtime_minutes,

    SUM(rejected_units) AS rejected_units,

    ROUND(
        SUM(rejected_units) / SUM(produced_units) * 100, 2
    ) AS rejection_rate

FROM production_quality
GROUP BY production_line
ORDER BY downtime_hours DESC;


-- Downtime by shift
SELECT
    shift,

    ROUND(SUM(downtime_minutes) / 60, 2)
        AS downtime_hours,

    ROUND(AVG(downtime_minutes), 2)
        AS average_downtime_minutes,

    SUM(rejected_units) AS rejected_units

FROM production_quality
GROUP BY shift
ORDER BY downtime_hours DESC;


-- Downtime and rejection comparison by line and shift
SELECT
    production_line,
    shift,

    SUM(downtime_minutes) AS downtime_minutes,
    SUM(rejected_units) AS rejected_units,

    ROUND(
        SUM(rejected_units) / SUM(produced_units) * 100, 2
    ) AS rejection_rate

FROM production_quality
GROUP BY production_line, shift
ORDER BY downtime_minutes DESC;