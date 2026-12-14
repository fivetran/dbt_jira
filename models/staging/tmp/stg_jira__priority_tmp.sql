{{ config(enabled=var('ctxt__using_jira', true) and var('jira_using_priorities', True)) }}

{{
    fivetran_utils.union_connections(
        connection_dictionary='jira_sources',
        single_source_name='jira',
        single_table_name='priority'
    )
}}
