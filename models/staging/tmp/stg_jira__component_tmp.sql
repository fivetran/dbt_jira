{{ config(enabled=var('ctxt__using_jira', true) and var('ctxt__jira_run_all_models', true) and var('jira_using_components', True)) }}

{{
    fivetran_utils.union_connections(
        connection_dictionary='jira_sources',
        single_source_name='jira',
        single_table_name='component'
    )
}}