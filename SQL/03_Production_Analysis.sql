USE manufacturing_quality;

SELECT
    SUM(planned_units) AS total_planned_units,
    SUM(produced_units) AS total_produced_units,
    SUM(good_units) AS total_good_units,
    SUM(rejected_units) AS total_rejected_units,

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
        SUM(good_units) / SUM(planned_units) * 100, 2
    ) AS good_output_vs_plan,

    ROUND(
        SUM(downtime_minutes) / 60, 2
    ) AS total_downtime_hours

FROM production_quality;