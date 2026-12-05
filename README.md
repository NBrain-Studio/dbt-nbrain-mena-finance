# dbt-nbrain-mena-finance (dbt Package + DuckDB SQL Macros)

Cross-warehouse **dbt** & **DuckDB** SQL macros for auditing MENA e-invoicing data pipelines: Saudi ZATCA 15-digit VAT, UAE Peppol PINT-AE `0235` TIN derivation, Egypt ETA 9-digit RINs, Jordan JoFotara 3-decimal JOD (`16%`), and Bahrain 3-decimal BHD (`10%`).

```yaml
# packages.yml
packages:
  - git: "https://github.com/NBrain-Studio/dbt-nbrain-mena-finance.git"
    revision: v1.0.0
```
