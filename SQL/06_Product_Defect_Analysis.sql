USE manufacturing_quality;

-- Product-wise performance
SELECT
    product,

    SUM(planned_units) AS planned_units,
    SUM(produced_units) AS produced_units,
    SUM(good_units) AS good_units,
    SUM(rejected_units) AS rejected_units,

    ROUND(
        SUM(rejected_units) / SUM(produced_units) * 100, 2
    ) AS rejection_rate,

    ROUND(
        SUM(good_units) / SUM(produced_units) * 100, 2
    ) AS ftr_percentage

FROM production_quality
GROUP BY product
ORDER BY rejection_rate DESC;


-- Defect-wise rejected quantity
SELECT
    primary_defect_type,

    COUNT(*) AS production_records,
    SUM(produced_units) AS produced_units,
    SUM(rejected_units) AS rejected_units,

    ROUND(
        SUM(rejected_units) / SUM(produced_units) * 100, 2
    ) AS defect_rejection_rate,

    ROUND(
        SUM(rejected_units) /
        (SELECT SUM(rejected_units) FROM production_quality) * 100,
        2
    ) AS rejection_contribution_percentage

FROM production_quality
GROUP BY primary_defect_type
ORDER BY rejected_units DESC;