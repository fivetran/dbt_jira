{{ config(enabled=var('ctxt__using_jira', true) and var('ctxt__jira_run_all_models', true)) }}

with base as (

    select * 
    from {{ ref('stg_jira__issue_link_tmp') }}
),

fields as (

    select
        {{
            fivetran_utils.fill_staging_columns(
                source_columns=adapter.get_columns_in_relation(ref('stg_jira__issue_link_tmp')),
                staging_columns=get_issue_link_columns()
            )
        }}
        {{ fivetran_utils.apply_source_relation(package_name='jira') }}
    from base
),

final as (

    select
        source_relation,
        issue_id,
        related_issue_id,
        relationship,
        _fivetran_synced 
    from fields
)

select * 
from final
