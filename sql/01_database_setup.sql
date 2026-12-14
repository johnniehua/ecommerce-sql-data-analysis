-- Run CREATE DATABASE only if it does not already exist.
-- PostgreSQL does not allow CREATE DATABASE inside a transaction block.
-- CREATE DATABASE ecommerce_analysis;

-- Connect to ecommerce_analysis, then verify:
SELECT current_database() AS current_database;

SELECT table_schema, table_name
FROM information_schema.tables
WHERE table_schema = 'public' AND table_type = 'BASE TABLE'
ORDER BY table_name;
