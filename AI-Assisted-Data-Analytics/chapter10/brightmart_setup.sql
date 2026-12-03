-- BrightMart synthetic retail data (AI-Assisted Data Analytics, Chapter 8)
-- Creates 4 tables: stores (200 rows), products (2,000 rows), store_targets (400 rows), sales (20,000,000 rows).
-- Deterministic: every run, on any Spark engine, produces exactly the same data.
-- Run in the Databricks SQL editor (or a SQL notebook cell). Takes about 1-2 minutes on Free Edition.

USE CATALOG workspace;            -- the default catalog of a Free Edition workspace
CREATE SCHEMA IF NOT EXISTS brightmart;
USE SCHEMA brightmart;

CREATE OR REPLACE TABLE stores AS
SELECT CAST(id AS INT) AS store_id,
       element_at(array('North','South','East','West','Central'), CAST(pmod(xxhash64(id, 101), 5) AS INT) + 1) AS region,
       element_at(array('Mall','Street','Outlet'), CAST(pmod(xxhash64(id, 102), 3) AS INT) + 1) AS store_type,
       date_add(DATE'2015-01-01', CAST(pmod(xxhash64(id, 103), 3000) AS INT)) AS opened_on
FROM range(1, 201);

CREATE OR REPLACE TABLE products AS
SELECT CAST(id AS INT) AS product_id,
       element_at(array('Grocery','Household','Electronics','Clothing','Toys','Sports','Beauty','Books'),
                  CAST(pmod(xxhash64(id, 201), 8) AS INT) + 1) AS category,
       ROUND(element_at(array(1.0, 1.5, 12.0, 4.0, 3.0, 5.0, 2.5, 2.0), CAST(pmod(xxhash64(id, 201), 8) AS INT) + 1)
             * (2 + pmod(xxhash64(id, 202), 1800) / 100.0), 2) AS unit_price
FROM range(1, 2001);

CREATE OR REPLACE TABLE store_targets AS
SELECT CAST(s.id AS INT) AS store_id, CAST(y.id AS INT) AS year,
       CAST(4000000 + pmod(xxhash64(s.id, y.id, 301), 1000000) AS DECIMAL(12, 2)) AS revenue_target
FROM range(1, 201) s CROSS JOIN range(2024, 2026) y;

CREATE OR REPLACE TABLE sales AS
WITH base AS (
  SELECT id,
         date_add(DATE'2024-01-01', CAST(pmod(xxhash64(id, 1), 731) AS INT)) AS d,
         CAST(pmod(xxhash64(id, 2), 200) + 1 AS INT) AS sid,
         CAST(pmod(xxhash64(id, 3), 2000) + 1 AS INT) AS product_id
  FROM range(1, 20000001)
), enriched AS (
  SELECT b.*, st.region, st.store_type, p.category,
         CASE WHEN pmod(xxhash64(b.id, 4), 100) <
                   CASE WHEN year(b.d) = 2024 THEN 28 WHEN st.region = 'East' THEN 55 ELSE 38 END
              THEN 'Online' ELSE 'Store' END AS channel
  FROM base b JOIN stores st ON b.sid = st.store_id JOIN products p USING (product_id)
)
SELECT id AS sale_id,
       CASE WHEN pmod(xxhash64(id, 7), 1000000) < 3 THEN DATE'2099-01-01' ELSE d END AS sale_date,
       CASE WHEN pmod(xxhash64(id, 6), 10000) < 5 THEN NULL ELSE sid END AS store_id,
       product_id,
       channel,
       CAST((pmod(xxhash64(id, 5), 4) + 1 + CASE WHEN month(d) IN (11, 12) AND pmod(xxhash64(id, 10), 2) = 0 THEN 1 ELSE 0 END)
            * CASE WHEN pmod(xxhash64(id, 8), 1000) < (CASE WHEN channel = 'Online' THEN 60 ELSE 15 END
                                                       + CASE WHEN category = 'Clothing' THEN 40 ELSE 0 END)
                   THEN -1 ELSE 1 END AS INT) AS quantity,
       LEAST(element_at(array(0.0, 0.0, 0.0, 0.0, 0.0, 0.05, 0.10, 0.10, 0.20, 0.30), CAST(pmod(xxhash64(id, 9), 10) AS INT) + 1)
             + CASE WHEN store_type = 'Outlet' THEN 0.15 ELSE 0 END, 0.5) AS discount
FROM enriched;
