{{ config(enabled=var('ctxt__using_jira', true) and var('ctxt__jira_run_all_models', true)) }}

with base as (

    select * 
    from {{ ref('stg_jira__issue_multiselect_history_tmp') }}
),

fields as (

    select
        {{
            fivetran_utils.fill_staging_columns(
                source_columns=adapter.get_columns_in_relation(ref('stg_jira__issue_multiselect_history_tmp')),
                staging_columns=get_issue_multiselect_history_columns()
            )
        }}
        {{ fivetran_utils.apply_source_relation(package_name='jira') }}
    from base
),

final as (

    select
        source_relation,
        _fivetran_id,
        cast(field_id as {{ dbt.type_string() }}) as field_id,
        issue_id,
        {% if target.type == 'snowflake' %}
        cast("TIME" as {{ dbt.type_timestamp() }})
        {% elif target.type == 'redshift' %}
        cast("time" as {{ dbt.type_timestamp() }})
        {% else %}
        cast(time as {{ dbt.type_timestamp() }})
        {% endif %} as updated_at,
        value as field_value,
        author_id,
        is_active,
        _fivetran_synced
    from fields
)

select * 
from final
