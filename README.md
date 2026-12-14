# Snowflake and dbt analytics engineering lab

Synthetic retail data transformed using dbt Core. Local DuckDB is the default test target; a separate Snowflake profile example is supplied for an authorized Snowflake account. No live Snowflake account or warehouse is provisioned.

```mermaid
flowchart LR
  A[CSV seeds] --> B[Staging views]
  B --> C[Customer dimension]
  B --> D[Incremental order fact]
  C --> E[Daily revenue mart]
  D --> E
```

## Local quick start
Python 3.11 recommended.
```bash
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
dbt build --profiles-dir profiles/local
dbt build --profiles-dir profiles/local
python verify.py
```
The fact uses a unique key and MERGE; a full source scan deliberately handles late changes and avoids unsafe global watermark assumptions. This is incremental target maintenance, not optimized incremental source extraction. The second build must not duplicate facts. The project includes generic tests, singular reconciliation tests, and a changed-seed integration scenario in CI.

## Optional Snowflake
Install requirements-snowflake.txt in a separate environment and configure the variables in docs/snowflake.md. Use a dedicated sandbox database/schema and an authorized role. Snowflake compute can incur charges. Run with --profiles-dir profiles/snowflake. Local DuckDB verification does not establish Snowflake compatibility or performance; verify on your authorized account before claiming hands-on Snowflake deployment.

All data is fictional. No client or employer information.
