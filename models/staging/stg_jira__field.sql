{{ config(enabled=var('ctxt__using_jira', true) and var('ctxt__jira_run_all_models', true)) }}

with base as (

    select * 
    from {{ ref('stg_jira__field_tmp') }}
),

fields as (

    select
        {{
            fivetran_utils.fill_staging_columns(
                source_columns=adapter.get_columns_in_relation(ref('stg_jira__field_tmp')),
                staging_columns=get_field_columns()
            )
        }}
        {{ fivetran_utils.apply_source_relation(package_name='jira') }}
    from base
),

final as (

    select
        source_relation,
        cast(id as {{ dbt.type_string() }}) as field_id,
        is_array,
        is_custom,
        name as field_name,
        _fivetran_synced
    from fields
)

select * 
from final