USE manufacturing_quality;

SELECT
    shift,

    SUM(planned_units) AS planned_units,
    SUM(produced_units) AS produced_units,
    SUM(good_units) AS good_units,
    SUM(rejected_units) AS rejected_units,

    ROUND(
        SUM(rejected_units) / SUM(produced_units) * 100, 2
    ) AS rejection_rate,

    ROUND(
        SUM(good_units) / SUM(produced_units) * 100, 2
    ) AS ftr_percentage,

    ROUND(
        SUM(produced_units) / SUM(planned_units) * 100, 2
    ) AS production_achievement,

    ROUND(
        SUM(downtime_minutes) / 60, 2
    ) AS downtime_hours,

    ROUND(
        AVG(downtime_minutes), 2
    ) AS average_downtime_minutes

FROM production_quality
GROUP BY shift
ORDER BY rejection_rate DESC;