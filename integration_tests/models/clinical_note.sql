{{ config(
     enabled = var('clinical_notes_enabled', False) | as_bool
   )
}}

{%- set tuva_columns -%}
      note_id
    , person_id
    , patient_id
    , encounter_id
    , note_type
    , note_subtype
    , note_title
    , note_text
    , note_format
    , authored_datetime
    , note_status
    , author_practitioner_id
{%- endset -%}

{# Uncomment the columns below to test extension columns passthrough feature #}
{%- set tuva_extensions -%}
    {# , note_id as x_temp_note_id #}
    {# , note_type as zzz_temp_note_type #}
{%- endset -%}

{%- set tuva_metadata -%}
    , data_source
    , file_name
    , ingest_datetime
{%- endset -%}

{# Uncomment the synthetic extension columns below to test extension columns passthrough feature #}
{%- set tuva_synthetic_extensions -%}
    {# , cast(null as {{ dbt.type_string() }}) as x_temp_note_id #}
    {# , cast(null as {{ dbt.type_string() }}) as zzz_temp_note_type #}
{%- endset -%}

{% if var('use_synthetic_data') == true -%}

select {% if target.type == 'fabric' %} top 0 {% else %}{% endif %}
  cast(null as {{ dbt.type_string() }}) as note_id
, cast(null as {{ dbt.type_string() }}) as person_id
, cast(null as {{ dbt.type_string() }}) as patient_id
, cast(null as {{ dbt.type_string() }}) as encounter_id
, cast(null as {{ dbt.type_string() }}) as note_type
, cast(null as {{ dbt.type_string() }}) as note_subtype
, cast(null as {{ dbt.type_string() }}) as note_title
, cast(null as {{ dbt.type_string() }}) as note_text
, cast(null as {{ dbt.type_string() }}) as note_format
, cast(null as {{ dbt.type_timestamp() }}) as authored_datetime
, cast(null as {{ dbt.type_string() }}) as note_status
, cast(null as {{ dbt.type_string() }}) as author_practitioner_id
{{ tuva_synthetic_extensions }}
, cast(null as {{ dbt.type_string() }}) as data_source
, cast(null as {{ dbt.type_string() }}) as file_name
, cast(null as {{ dbt.type_timestamp() }}) as ingest_datetime
{{ limit_zero() }}

{%- else -%}

select
    {{ tuva_columns }}
    {{ tuva_extensions }}
    {{ tuva_metadata }}
from {{ source('source_input', 'clinical_note') }}

{%- endif %}
