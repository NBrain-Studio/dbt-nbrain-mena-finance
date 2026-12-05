-- Load directly in DuckDB: .read duckdb/mena_tax_macros.sql
CREATE OR REPLACE MACRO nbrain_valid_saudi_vat(v) AS (length(trim(v)) = 15 AND starts_with(trim(v), '3') AND ends_with(trim(v), '3'));
CREATE OR REPLACE MACRO nbrain_uae_peppol_endpoint(trn) AS (CASE WHEN length(trim(trn)) = 15 AND starts_with(trim(trn), '100') THEN '0235:' || substr(trim(trn), 1, 10) ELSE NULL END);
CREATE OR REPLACE MACRO nbrain_valid_egypt_rin(rin) AS (length(trim(rin)) = 9 AND NOT starts_with(trim(rin), '0'));
CREATE OR REPLACE MACRO nbrain_vat_sar_15(net) AS (round(CAST(net AS DECIMAL(18,2)) * 0.15, 2));
CREATE OR REPLACE MACRO nbrain_vat_jod_16(net) AS (round(CAST(net AS DECIMAL(18,3)) * 0.16, 3));
CREATE OR REPLACE MACRO nbrain_vat_bhd_10(net) AS (round(CAST(net AS DECIMAL(18,3)) * 0.10, 3));
CREATE OR REPLACE MACRO nbrain_vat_aed_5(net) AS (round(CAST(net AS DECIMAL(18,2)) * 0.05, 2));
