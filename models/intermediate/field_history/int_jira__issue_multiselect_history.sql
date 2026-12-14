{{ config(enabled=var('ctxt__using_jira', true) and var('ctxt__jira_run_all_models', true)) }}

with issue_multiselect_history as (

    select *
    from {{ ref('stg_jira__issue_multiselect_history') }}
    
), 

fields as (
      
    select *
    from {{ ref('stg_jira__field') }}

), 

joined as (

  select
    issue_multiselect_history.*,
    lower(fields.field_name) as field_name,
    cast({{ dbt.date_trunc('week', 'issue_multiselect_history.updated_at') }} as date) as updated_at_week

  from issue_multiselect_history
  join fields
    on fields.field_id = issue_multiselect_history.field_id
    and fields.source_relation = issue_multiselect_history.source_relation

)

select *
from joined