{{ config(enabled=var('jira__run_non_context_models', true)) }}

with base as (

    select * 
    from {{ ref('stg_jira__resolution_tmp') }}
),

fields as (

    select
        {{
            fivetran_utils.fill_staging_columns(
                source_columns=adapter.get_columns_in_relation(ref('stg_jira__resolution_tmp')),
                staging_columns=get_resolution_columns()
            )
        }}
        {{ fivetran_utils.apply_source_relation(package_name='jira') }}
    from base
),

final as (

    select
        source_relation,
        description as resolution_description,
        id as resolution_id,
        name as resolution_name,
        _fivetran_synced
    from fields
)

select * 
from final
