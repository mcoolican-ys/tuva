{{ config(
     enabled = var('clinical_notes_enabled', False) | as_bool
   )
}}

{%- set tuva_core_columns -%}
      cast(note_id as {{ dbt.type_string() }}) as note_id
    , cast(person_id as {{ dbt.type_string() }}) as person_id
    , cast(patient_id as {{ dbt.type_string() }}) as patient_id
    , cast(encounter_id as {{ dbt.type_string() }}) as encounter_id
    , cast(note_type as {{ dbt.type_string() }}) as note_type
    , cast(note_subtype as {{ dbt.type_string() }}) as note_subtype
    , cast(note_title as {{ dbt.type_string() }}) as note_title
    , cast(note_text as {{ dbt.type_string() }}) as note_text
    , cast(note_format as {{ dbt.type_string() }}) as note_format
    , {{ try_to_cast_datetime('authored_datetime') }} as authored_datetime
    , cast(note_status as {{ dbt.type_string() }}) as note_status
    , cast(author_practitioner_id as {{ dbt.type_string() }}) as author_practitioner_id
{%- endset -%}

{%- set tuva_metadata_columns -%}
      , cast(data_source as {{ dbt.type_string() }}) as data_source
    , cast('{{ var('tuva_last_run') }}' as {{ dbt.type_timestamp() }}) as tuva_last_run
{%- endset %}

{%- set tuva_extension_columns -%}
    {{ select_extension_columns(ref('input_layer__clinical_note'), strip_prefix=false) }}
{%- endset %}

select
    {{ tuva_core_columns }}
    {{ tuva_extension_columns }}
    {{ tuva_metadata_columns }}
from {{ ref('input_layer__clinical_note') }}
