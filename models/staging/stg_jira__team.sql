{{ config(enabled=var('ctxt__using_jira', true) and var('ctxt__jira_run_all_models', true) and var('jira_using_teams', True)) }}

with base as (

    select * 
    from {{ ref('stg_jira__team_tmp') }}
),

fields as (

    select
        {{
            fivetran_utils.fill_staging_columns(
                source_columns=adapter.get_columns_in_relation(ref('stg_jira__team_tmp')),
                staging_columns=get_team_columns()
            )
        }}
        {{ fivetran_utils.apply_source_relation(package_name='jira') }}
    from base
),

final as (

    select
        source_relation,
        cast(id as {{ dbt.type_string() }}) as team_id,
        is_shared as is_shared_team,
        is_visible as is_visible_team,
        name as team_name,
        title as team_title,
        _fivetran_synced
    from fields
)

select * 
from final
