-- ============================
-- PROJECT 01: PRODUCTION & QUALITY ANALYTICS
-- ============================

-- Overall Daily KPI with Daily Contribution %
SELECT
    production_date,
    SUM(total_qty) AS total_output,
    SUM(good_qty) AS good_output,
    SUM(defect_qty) AS defect_output,
    ROUND(SUM(good_qty)/SUM(total_qty)*100, 2) AS yield_pct,
    ROUND(SUM(defect_qty)/SUM(total_qty)*100, 2) AS defect_rate,
    ROUND(SUM(total_qty) * 100.0 / SUM(SUM(total_qty)) OVER (), 2) AS daily_contribution_pct
FROM production_output
GROUP BY production_date
ORDER BY production_date;

-- Machine Defect Ranking
SELECT
    machine_id,
    SUM(defect_qty) AS total_defect,
    ROUND(SUM(defect_qty)/SUM(total_qty)*100, 2) AS defect_rate,
    -- Rank machines by highest defect rate
    RANK() OVER (ORDER BY SUM(defect_qty)/SUM(total_qty) DESC) AS defect_rank
FROM production_output
GROUP BY machine_id
ORDER BY defect_rank;

-- Product Family Contribution & Defect Ranking
SELECT
    product_code,
    SUM(total_qty) AS total_output,
    SUM(defect_qty) AS total_defect,
    ROUND(SUM(defect_qty)/SUM(total_qty)*100, 2) AS defect_rate,
    -- Rank products by highest defect rate
    RANK() OVER (ORDER BY SUM(defect_qty)/SUM(total_qty) DESC) AS defect_rank,
    -- Contribution % of each product to total production
    ROUND(SUM(total_qty) * 100.0 / SUM(SUM(total_qty)) OVER (), 2) AS contribution_pct
FROM production_output
GROUP BY product_code
ORDER BY defect_rank;