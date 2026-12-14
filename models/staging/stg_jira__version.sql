{{ config(enabled=var('ctxt__using_jira', true) and var('ctxt__jira_run_all_models', true) and var('jira_using_versions', True)) }}

with base as (

    select * 
    from {{ ref('stg_jira__version_tmp') }}
),

fields as (

    select
        {{
            fivetran_utils.fill_staging_columns(
                source_columns=adapter.get_columns_in_relation(ref('stg_jira__version_tmp')),
                staging_columns=get_version_columns()
            )
        }}
        {{ fivetran_utils.apply_source_relation(package_name='jira') }}
    from base
),

final as (

    select
        source_relation,
        archived as is_archived,
        description,
        id as version_id,
        name as version_name,
        overdue as is_overdue,
        project_id,
        cast(release_date as {{ dbt.type_timestamp() }}) as release_date,
        released as is_released,
        cast(start_date as {{ dbt.type_timestamp() }}) as start_date
    from fields
)

select * 
from final