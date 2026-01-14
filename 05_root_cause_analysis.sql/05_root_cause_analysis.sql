-- ============================
-- PROJECT 03: ROOT CAUSE ANALYSIS
-- ============================

-- 1Monthly Yield Comparison + Contribution
SELECT
    MONTH(production_date) AS month,
    ROUND(SUM(good_qty)/SUM(total_qty)*100, 2) AS yield_pct,
    RANK() OVER (ORDER BY ROUND(SUM(good_qty)/SUM(total_qty)*100, 2) ASC) AS month_yield_rank,
    ROUND(SUM(total_qty) * 100.0 / SUM(SUM(total_qty)) OVER (), 2) AS monthly_contribution_pct
FROM production_output
GROUP BY MONTH(production_date)
ORDER BY month;

-- Worst Machine by Yield
SELECT
    machine_id,
    ROUND(SUM(good_qty)/SUM(total_qty)*100, 2) AS yield_pct,
    RANK() OVER (ORDER BY ROUND(SUM(good_qty)/SUM(total_qty)*100, 2)) AS yield_rank
FROM production_output
GROUP BY machine_id
ORDER BY yield_rank;


-- Worst Machine + Product Combo
SELECT
    machine_id,
    product_code,
    ROUND(SUM(defect_qty)/SUM(total_qty)*100, 2) AS defect_rate,
    RANK() OVER (ORDER BY ROUND(SUM(defect_qty)/SUM(total_qty)*100, 2) DESC) AS defect_rank
FROM production_output
GROUP BY machine_id, product_code
ORDER BY defect_rank;