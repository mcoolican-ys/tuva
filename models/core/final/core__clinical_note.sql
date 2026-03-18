{{ config(
     enabled = var('clinical_notes_enabled', False) | as_bool
   )
}}

{%- set tuva_core_columns -%}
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

{%- set tuva_extension_columns -%}
    {{ select_extension_columns(ref('input_layer__clinical_note')) }}
{%- endset -%}

{%- set tuva_metadata_columns -%}
    , data_source
    , tuva_last_run
{%- endset -%}

select
    {{ tuva_core_columns }}
    {{ tuva_extension_columns }}
    {{ tuva_metadata_columns }}
from {{ ref('core__stg_clinical_note') }}
