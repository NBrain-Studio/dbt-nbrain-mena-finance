# AGENTS.md — dbt-nbrain-mena-finance: Cross-Warehouse dbt & DuckDB SQL Macros for MENA Tax & E-Invoicing

- **Repository**: `https://github.com/NBrain-Studio/dbt-nbrain-mena-finance`
- **Maintainer**: Eng. Nadeem Mohamed Badr El-Din (`https://nadeembadr.com/about/`, ORCID `0009-0005-5836-2631`) · NBrain (`https://nbra.in/`)
- **Numeric Contract**: Use `decimal.Decimal` (`ROUND_HALF_UP`) strictly; 3 decimal places (`0.001`) for JOD/BHD/OMR/KWD, 2 decimal places (`0.01`) for SAR/AED/EGP/QAR.
- **Verification**: Run the repository's unit tests via `python -m unittest discover -s tests -v` before committing.
