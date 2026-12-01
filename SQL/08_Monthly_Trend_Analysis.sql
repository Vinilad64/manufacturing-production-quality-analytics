USE manufacturing_quality;

-- Daily production performance
SELECT
    DATE(STR_TO_DATE(production_date, '%d-%m-%Y'))
        AS production_day,

    SUM(planned_units) AS planned_units,
    SUM(produced_units) AS produced_units,
    SUM(good_units) AS good_units,
    SUM(rejected_units) AS rejected_units,

    ROUND(
        SUM(rejected_units) / SUM(produced_units) * 100, 2
    ) AS rejection_rate

FROM production_quality
GROUP BY production_day
ORDER BY production_day;


-- Monthly production and quality performance
SELECT
    DATE_FORMAT(
        STR_TO_DATE(production_date, '%d-%m-%Y'),
        '%Y-%m'
    ) AS production_month,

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

    ROUND(SUM(downtime_minutes) / 60, 2)
        AS downtime_hours

FROM production_quality
GROUP BY production_month
ORDER BY production_month;