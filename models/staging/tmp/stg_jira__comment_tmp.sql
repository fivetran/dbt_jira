{{ config(enabled=var('ctxt__using_jira', true)) }}

{{
    fivetran_utils.union_connections(
        connection_dictionary='jira_sources',
        single_source_name='jira',
        single_table_name='comment'
    )
}}