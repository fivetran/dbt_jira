{{ config(enabled=var('jira__run_non_context_models', true)) }}

{{
    fivetran_utils.union_connections(
        connection_dictionary='jira_sources',
        single_source_name='jira',
        single_table_name='issue_multiselect_history'
    )
}}