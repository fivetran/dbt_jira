{{ config(enabled=var('ctxt__using_jira', true) and var('ctxt__jira_run_all_models', true)) }}

with base as (

    select * 
    from {{ ref('stg_jira__field_option_tmp') }}
),

fields as (

    select
        {{
            fivetran_utils.fill_staging_columns(
                source_columns=adapter.get_columns_in_relation(ref('stg_jira__field_option_tmp')),
                staging_columns=get_field_option_columns()
            )
        }}
        {{ fivetran_utils.apply_source_relation(package_name='jira') }}
    from base
),

final as (

    select
        source_relation,
        id as field_id,
        parent_id as parent_field_id,
        name as field_option_name
    from fields
)

select * 
from final