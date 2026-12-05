{% macro is_valid_saudi_zatca_vat(col) %}
  (length(trim(cast({{ col }} as varchar))) = 15 and left(trim(cast({{ col }} as varchar)), 1) = '3' and right(trim(cast({{ col }} as varchar)), 1) = '3')
{% endmacro %}

{% macro derive_uae_peppol_endpoint(trn_col) %}
  case
    when length(trim(cast({{ trn_col }} as varchar))) = 15 and left(trim(cast({{ trn_col }} as varchar)), 3) = '100'
    then '0235:' || left(trim(cast({{ trn_col }} as varchar)), 10)
    else null
  end
{% endmacro %}

{% macro is_valid_egypt_eta_rin(col) %}
  (length(trim(cast({{ col }} as varchar))) = 9 and left(trim(cast({{ col }} as varchar)), 1) != '0')
{% endmacro %}

{% macro compute_mena_vat_exact(net_col, currency_code) %}
  {% if currency_code in ('JOD', 'BHD', 'OMR', 'KWD') %}
    round(cast({{ net_col }} as decimal(18, 3)) * {% if currency_code == 'JOD' %}0.16{% elif currency_code == 'BHD' %}0.10{% elif currency_code == 'OMR' %}0.05{% else %}0.00{% endif %}, 3)
  {% else %}
    round(cast({{ net_col }} as decimal(18, 2)) * {% if currency_code == 'SAR' %}0.15{% elif currency_code == 'EGP' %}0.14{% elif currency_code == 'AED' %}0.05{% else %}0.00{% endif %}, 2)
  {% endif %}
{% endmacro %}
