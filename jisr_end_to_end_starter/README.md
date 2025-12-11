# JISR End-to-End Starter (Postgres + dbt + Metadata)

This starter gives you a complete, minimal pipeline:
- RAW → STAGING → MARTS with dbt
- SQL scripts to create schemas, seed sample data, and expose a metadata catalog view from Postgres (outside dbt)
- Ready to run `dbt build` and `dbt docs`

## Quick Start

1) Create DB and schemas, and seed sample data:
```bash
psql -U <user> -h localhost -d postgres -f sql/00_create_db_and_schemas.sql
psql -U <user> -h localhost -d jisr_demo -f sql/01_seed_raw_data.sql
psql -U <user> -h localhost -d jisr_demo -f sql/02_metadata_catalog_view.sql
```

2) Configure your `~/.dbt/profiles.yml` with the `jisr_dbt` profile (see `dbt/jisr_dbt/profiles.yml.example`).

3) Run dbt from the `dbt/jisr_dbt` folder:
```bash
cd dbt/jisr_dbt
dbt deps
dbt build
dbt docs serve
```

4) Show metadata outside dbt:
```sql
SELECT * FROM metadata.columns_catalog ORDER BY table_schema, table_name, column_name;
```

## Notes
- Avoid reserved names like `timestamp`. Use `*_ts` or `*_date`.
- The SQL provided here supersedes earlier scratch snippets.
- You can later add Snowflake, OpenMetadata, or DataHub; this starter focuses on Postgres + dbt to get you end-to-end quickly.
