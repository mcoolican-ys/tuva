{{ config(
     enabled = var('clinical_notes_enabled', False) | as_bool
   )
}}
select *
from {{ ref('clinical_note') }}
