-- Load CSV data into table
LOAD DATA INFILE
'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/manufacturing_analytics.csv'
INTO TABLE production_output
FIELDS TERMINATED BY ','
IGNORE 1 ROWS
(
 product_code,
 product_id,
 machine_id,
 production_date,
 total_qty,
 good_qty,
 defect_qty
);

-- Verify import (show first 10 rows)
SELECT * 
FROM production_output
LIMIT 10;