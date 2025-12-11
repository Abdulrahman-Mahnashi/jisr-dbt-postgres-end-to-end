-- 02_metadata_catalog_view.sql
-- Creates a metadata schema and a view that exposes column-level metadata directly from Postgres

CREATE SCHEMA IF NOT EXISTS metadata;

-- Comments examples (add more as needed)
COMMENT ON TABLE staging.stg_employees IS 'Employees normalized from raw.';
COMMENT ON COLUMN staging.stg_employees.status IS 'active/inactive/terminated';

-- Build a columns catalog view that includes column comments
CREATE OR REPLACE VIEW metadata.columns_catalog AS
SELECT 
  c.table_schema,
  c.table_name,
  c.column_name,
  c.data_type,
  c.is_nullable,
  pgd.description AS column_comment
FROM information_schema.columns c
LEFT JOIN pg_catalog.pg_statio_all_tables st
  ON st.schemaname = c.table_schema AND st.relname = c.table_name
LEFT JOIN pg_catalog.pg_description pgd
  ON pgd.objoid = st.relid AND pgd.objsubid = c.ordinal_position
WHERE c.table_schema IN ('raw','staging','marts')
ORDER BY c.table_schema, c.table_name, c.ordinal_position;
