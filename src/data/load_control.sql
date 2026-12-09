-- =============================================================================
-- Seed / refresh app.pipeline_control  (now includes @primary_key)
-- 257 entities. NULL primary_key = no key defined in source.
-- =============================================================================

EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.variance_document_xref',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'variance_document_xref',
    @source_query_template = 'SELECT *
FROM public.variance_document_xref',
    @watermark_column = '',
    @primary_key = 'variance_document_xref_guid',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.now_application_document_identity_xref',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'now_application_document_identity_xref',
    @source_query_template = 'SELECT *
FROM public.now_application_document_identity_xref
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'messageid',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.project_summary_ministry_comment',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'project_summary_ministry_comment',
    @source_query_template = 'SELECT *
FROM public.project_summary_ministry_comment
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'project_summary_ministry_comment_guid',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.mine_incident_category_xref',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mine_incident_category_xref',
    @source_query_template = 'SELECT *
FROM public.mine_incident_category_xref',
    @watermark_column = '',
    @primary_key = 'mine_incident_id',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.mine_report_req_permit_condition_xref',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mine_report_req_permit_condition_xref',
    @source_query_template = 'SELECT *
FROM public.mine_report_req_permit_condition_xref
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'mine_report_req_permit_condition_xref_guid',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.mine_incident',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mine_incident',
    @source_query_template = 'SELECT *
FROM public.mine_incident
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'mine_incident_id',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.document_manager',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'document_manager',
    @source_query_template = 'SELECT *
FROM public.document_manager
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'document_manager_id',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.mine_alert',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mine_alert',
    @source_query_template = 'SELECT *
FROM public.mine_alert
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'mine_alert_guid',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.etl_permit',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'etl_permit',
    @source_query_template = 'SELECT *
FROM public.etl_permit',
    @watermark_column = '',
    @primary_key = NULL,
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.party_business_role_appt',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'party_business_role_appt',
    @source_query_template = 'SELECT *
FROM public.party_business_role_appt
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'party_business_role_appt_id',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.notice_of_departure',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'notice_of_departure',
    @source_query_template = 'SELECT *
FROM public.notice_of_departure
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'nod_guid',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.explosives_permit',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'explosives_permit',
    @source_query_template = 'SELECT *
FROM public.explosives_permit
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'explosives_permit_guid',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.etl_activity_detail',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'etl_activity_detail',
    @source_query_template = 'SELECT *
FROM public.etl_activity_detail',
    @watermark_column = '',
    @primary_key = 'activity_detail_id',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.camp_detail',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'camp_detail',
    @source_query_template = 'SELECT *
FROM public.camp_detail',
    @watermark_column = '',
    @primary_key = 'activity_detail_id',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.etl_mine',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'etl_mine',
    @source_query_template = 'SELECT *
FROM public.etl_mine',
    @watermark_column = '',
    @primary_key = NULL,
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.etl_bond',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'etl_bond',
    @source_query_template = 'SELECT *
FROM public.etl_bond',
    @watermark_column = '',
    @primary_key = NULL,
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'MTOPROD',
    @source_entity = 'MTA.MTA_TENURE',
    @source_connection_string = 'nrkdb02.bcgov:1521/mtoprod.nrs.bcgov',
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net/',
    @target_schema = 'raw/parquet',
    @target_table = 'MTA_TENURE',
    @source_query_template = 'SELECT * FROM MTA.MTA_TENURE',
    @watermark_column = 'TENURE_NUMBER_ID',
    @primary_key = NULL,
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.permit_amendment',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'permit_amendment',
    @source_query_template = 'SELECT *
FROM public.permit_amendment
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'permit_amendment_id',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.camp',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'camp',
    @source_query_template = 'SELECT *
FROM public.camp',
    @watermark_column = '',
    @primary_key = 'activity_summary_id',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.now_application_tier',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'now_application_tier',
    @source_query_template = 'SELECT *
FROM public.now_application_tier
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'now_application_tier_id',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.required_document_due_date_type',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'required_document_due_date_type',
    @source_query_template = 'SELECT *
FROM public.required_document_due_date_type
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'req_document_due_date_type',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.now_application_gis_export_view2',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'now_application_gis_export_view2',
    @source_query_template = 'SELECT *
FROM public.now_application_gis_export_view2',
    @watermark_column = '',
    @primary_key = NULL,
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.permit_conditions',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'permit_conditions',
    @source_query_template = 'SELECT *
FROM public.permit_conditions
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'permit_condition_id',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.itrb_exemption_status',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'itrb_exemption_status',
    @source_query_template = 'SELECT *
FROM public.itrb_exemption_status
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'itrb_exemption_status_code',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.help',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'help',
    @source_query_template = 'SELECT *
FROM public.help
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'help_guid',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.sub_division_code',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'sub_division_code',
    @source_query_template = 'SELECT *
FROM public.sub_division_code
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'sub_division_code',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.user',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'user',
    @source_query_template = 'SELECT *
FROM public.user
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'sub',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.explosives_permit_amendment',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'explosives_permit_amendment',
    @source_query_template = 'SELECT *
FROM public.explosives_permit_amendment
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'explosives_permit_amendment_guid',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.bond_type',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'bond_type',
    @source_query_template = 'SELECT *
FROM public.bond_type
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'bond_type_code',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.now_application_progress',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'now_application_progress',
    @source_query_template = 'SELECT *
FROM public.now_application_progress
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'application_progress_id',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.information_requirements_table',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'information_requirements_table',
    @source_query_template = 'SELECT *
FROM public.information_requirements_table
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'irt_guid',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.project_summary_authorization_document_xref',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'project_summary_authorization_document_xref',
    @source_query_template = 'SELECT *
FROM public.project_summary_authorization_document_xref',
    @watermark_column = '',
    @primary_key = 'project_summary_authorization_document_xref_guid',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.mine_disturbance_tenure_type',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mine_disturbance_tenure_type',
    @source_query_template = 'SELECT *
FROM public.mine_disturbance_tenure_type',
    @watermark_column = '',
    @primary_key = 'mine_disturbance_code',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.bond_permit_xref',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'bond_permit_xref',
    @source_query_template = 'SELECT *
FROM public.bond_permit_xref',
    @watermark_column = '',
    @primary_key = 'bond_id',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.mine_type_detail_xref',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mine_type_detail_xref',
    @source_query_template = 'SELECT *
FROM public.mine_type_detail_xref
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'mine_type_detail_xref_guid',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.article_act_code',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'article_act_code',
    @source_query_template = 'SELECT *
FROM public.article_act_code
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'article_act_code',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.etl_equipment',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'etl_equipment',
    @source_query_template = 'SELECT *
FROM public.etl_equipment',
    @watermark_column = '',
    @primary_key = 'equipment_id',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.subscription',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'subscription',
    @source_query_template = 'SELECT *
FROM public.subscription',
    @watermark_column = '',
    @primary_key = 'subscription_id',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.activity_equipment_xref',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'activity_equipment_xref',
    @source_query_template = 'SELECT *
FROM public.activity_equipment_xref',
    @watermark_column = '',
    @primary_key = 'equipment_id',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.mine_incident_status_code',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mine_incident_status_code',
    @source_query_template = 'SELECT *
FROM public.mine_incident_status_code
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'mine_incident_status_code',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.ams_final_application_document_xref',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'ams_final_application_document_xref',
    @source_query_template = 'SELECT *
FROM public.ams_final_application_document_xref',
    @watermark_column = '',
    @primary_key = 'ams_final_application_document_xref_guid',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.now_application_delay',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'now_application_delay',
    @source_query_template = 'SELECT *
FROM public.now_application_delay
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'now_application_delay_id',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds_nris',
    @source_system = 'mds',
    @source_entity = 'nris.work_order_status',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'nris_work_order_status',
    @source_query_template = 'SELECT *
FROM nris.work_order_status',
    @watermark_column = '',
    @primary_key = NULL,
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.duplicate_permit_mapping',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'duplicate_permit_mapping',
    @source_query_template = 'SELECT *
FROM public.duplicate_permit_mapping',
    @watermark_column = '',
    @primary_key = NULL,
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.settling_pond_detail',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'settling_pond_detail',
    @source_query_template = 'SELECT *
FROM public.settling_pond_detail',
    @watermark_column = '',
    @primary_key = 'activity_detail_id',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.explosives_permit_magazine_type',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'explosives_permit_magazine_type',
    @source_query_template = 'SELECT *
FROM public.explosives_permit_magazine_type
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'explosives_permit_magazine_type_code',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds_nris',
    @source_system = 'mds',
    @source_entity = 'nris.inspection_document_xref',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'nris_inspection_document_xref',
    @source_query_template = 'SELECT *
FROM nris.inspection_document_xref',
    @watermark_column = 'update_timestamp',
    @primary_key = NULL,
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.mine_document',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mine_document',
    @source_query_template = 'SELECT *
FROM public.mine_document
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'mine_document_guid',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.minespace_user',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'minespace_user',
    @source_query_template = 'SELECT *
FROM public.minespace_user
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'user_id',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.explosives_permit_document_type',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'explosives_permit_document_type',
    @source_query_template = 'SELECT *
FROM public.explosives_permit_document_type
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'explosives_permit_document_type_code',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.permits_to_delete',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'permits_to_delete',
    @source_query_template = 'SELECT *
FROM public.permits_to_delete',
    @watermark_column = '',
    @primary_key = NULL,
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.project_contact',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'project_contact',
    @source_query_template = 'SELECT *
FROM public.project_contact
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'project_contact_guid',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds_nris',
    @source_system = 'mds',
    @source_entity = 'nris.mine_type',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'nris_mine_type',
    @source_query_template = 'SELECT *
FROM nris.mine_type',
    @watermark_column = '',
    @primary_key = NULL,
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.water_supply_detail',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'water_supply_detail',
    @source_query_template = 'SELECT *
FROM public.water_supply_detail',
    @watermark_column = '',
    @primary_key = 'activity_detail_id',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.mine_incident_document_type_code',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mine_incident_document_type_code',
    @source_query_template = 'SELECT *
FROM public.mine_incident_document_type_code
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'mine_incident_document_type_code',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.mine_report_submission_status_code',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mine_report_submission_status_code',
    @source_query_template = 'SELECT *
FROM public.mine_report_submission_status_code
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'mine_report_submission_status_code',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.core_user',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'core_user',
    @source_query_template = 'SELECT *
FROM public.core_user
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'core_user_id',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.permit_status_code',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'permit_status_code',
    @source_query_template = 'SELECT *
FROM public.permit_status_code
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'permit_status_code',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.project_link',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'project_link',
    @source_query_template = 'SELECT *
FROM public.project_link
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'project_link_guid',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.permit_amendment_type_code',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'permit_amendment_type_code',
    @source_query_template = 'SELECT *
FROM public.permit_amendment_type_code
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'permit_amendment_type_code',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.ams_final_application',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'ams_final_application',
    @source_query_template = 'SELECT *
FROM public.ams_final_application
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'ams_final_application_guid',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.permit_amendment_document',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'permit_amendment_document',
    @source_query_template = 'SELECT *
FROM public.permit_amendment_document
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'permit_amendment_document_guid',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.etl_manager',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'etl_manager',
    @source_query_template = 'SELECT *
FROM public.etl_manager',
    @watermark_column = '',
    @primary_key = NULL,
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.requirements',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'requirements',
    @source_query_template = 'SELECT *
FROM public.requirements
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'requirement_guid',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.now_party_appointment',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'now_party_appointment',
    @source_query_template = 'SELECT *
FROM public.now_party_appointment
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'now_party_appointment_id',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.underground_exploration_detail',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'underground_exploration_detail',
    @source_query_template = 'SELECT *
FROM public.underground_exploration_detail',
    @watermark_column = '',
    @primary_key = 'activity_detail_id',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.bond_document_type',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'bond_document_type',
    @source_query_template = 'SELECT *
FROM public.bond_document_type
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'bond_document_type_code',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.mine_incident_followup_investigation_type',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mine_incident_followup_investigation_type',
    @source_query_template = 'SELECT *
FROM public.mine_incident_followup_investigation_type
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'mine_incident_followup_investigation_type_code',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.user_version',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'user_version',
    @source_query_template = 'SELECT *
FROM public.user_version
WHERE update_timestamp >= @from_date
  AND update_timestamp < @to_date',
    @watermark_column = 'update_timestamp',
    @primary_key = 'sub',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.exploration_surface_drilling',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'exploration_surface_drilling',
    @source_query_template = 'SELECT *
FROM public.exploration_surface_drilling',
    @watermark_column = '',
    @primary_key = 'activity_summary_id',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.variance_document_category_code',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'variance_document_category_code',
    @source_query_template = 'SELECT *
FROM public.variance_document_category_code
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'variance_document_category_code',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds_nris',
    @source_system = 'mds',
    @source_entity = 'nris.inspection',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'nris_inspection',
    @source_query_template = 'SELECT *
FROM nris.inspection',
    @watermark_column = 'update_timestamp',
    @primary_key = NULL,
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.now_application_document_sub_type',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'now_application_document_sub_type',
    @source_query_template = 'SELECT *
FROM public.now_application_document_sub_type
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'now_application_document_sub_type_code',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.permit',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'permit',
    @source_query_template = 'SELECT *
FROM public.permit
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'permit_id',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.equipment',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'equipment',
    @source_query_template = 'SELECT *
FROM public.equipment
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'equipment_id',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.permit_condition_category',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'permit_condition_category',
    @source_query_template = 'SELECT *
FROM public.permit_condition_category
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'condition_category_code',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.mine_document_version',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mine_document_version',
    @source_query_template = 'SELECT *
FROM public.mine_document_version
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = NULL,
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.permit_condition_review_assignment_version',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'permit_condition_review_assignment_version',
    @source_query_template = 'SELECT *
FROM public.permit_condition_review_assignment_version
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'condition_review_assignment_guid',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.minespace_user_mds_mine_access',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'minespace_user_mds_mine_access',
    @source_query_template = 'SELECT *
FROM public.minespace_user_mds_mine_access',
    @watermark_column = '',
    @primary_key = 'user_id',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.building_detail',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'building_detail',
    @source_query_template = 'SELECT *
FROM public.building_detail',
    @watermark_column = '',
    @primary_key = 'activity_detail_id',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.reclamation_invoice',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'reclamation_invoice',
    @source_query_template = 'SELECT *
FROM public.reclamation_invoice
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'reclamation_invoice_id',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.now_application_review_type',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'now_application_review_type',
    @source_query_template = 'SELECT *
FROM public.now_application_review_type
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'now_application_review_type_code',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.project_summary_contact',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'project_summary_contact',
    @source_query_template = 'SELECT *
FROM public.project_summary_contact
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'project_summary_contact_guid',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.etl_status',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'etl_status',
    @source_query_template = 'SELECT *
FROM public.etl_status',
    @watermark_column = '',
    @primary_key = NULL,
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.emli_contact',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'emli_contact',
    @source_query_template = 'SELECT *
FROM public.emli_contact
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'contact_guid',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.party_orgbook_entity',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'party_orgbook_entity',
    @source_query_template = 'SELECT *
FROM public.party_orgbook_entity
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'party_orgbook_entity_id',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.bond_history',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'bond_history',
    @source_query_template = 'SELECT *
FROM public.bond_history
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'bond_history_id',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.address_type_code',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'address_type_code',
    @source_query_template = 'SELECT *
FROM public.address_type_code
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'address_type_code',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.municipality',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'municipality',
    @source_query_template = 'SELECT *
FROM public.municipality
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'municipality_guid',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.project_summary_permit_type',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'project_summary_permit_type',
    @source_query_template = 'SELECT *
FROM public.project_summary_permit_type
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'project_summary_permit_type',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.party_verifiable_credential_connection',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'party_verifiable_credential_connection',
    @source_query_template = 'SELECT *
FROM public.party_verifiable_credential_connection
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'invitation_id',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.major_mine_application_document_type',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'major_mine_application_document_type',
    @source_query_template = 'SELECT *
FROM public.major_mine_application_document_type
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'major_mine_application_document_type_code',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.permit_amendment_orgbook_publish_status',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'permit_amendment_orgbook_publish_status',
    @source_query_template = 'SELECT *
FROM public.permit_amendment_orgbook_publish_status
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'unsigned_payload_hash',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.now_application_document_type',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'now_application_document_type',
    @source_query_template = 'SELECT *
FROM public.now_application_document_type
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'now_application_document_type_code',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.mine_report_due_date_type',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mine_report_due_date_type',
    @source_query_template = 'SELECT *
FROM public.mine_report_due_date_type
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'mine_report_due_date_type',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.permit_condition_tag',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'permit_condition_tag',
    @source_query_template = 'SELECT *
FROM public.permit_condition_tag
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'permit_condition_tag_guid',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.surface_bulk_sample',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'surface_bulk_sample',
    @source_query_template = 'SELECT *
FROM public.surface_bulk_sample',
    @watermark_column = '',
    @primary_key = 'activity_summary_id',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.activity_summary',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'activity_summary',
    @source_query_template = 'SELECT *
FROM public.activity_summary
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'activity_summary_id',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.tsf_operating_status',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'tsf_operating_status',
    @source_query_template = 'SELECT *
FROM public.tsf_operating_status
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'tsf_operating_status_code',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.mine_incident_note',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mine_incident_note',
    @source_query_template = 'SELECT *
FROM public.mine_incident_note
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'mine_incident_note_guid',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.project_decision_package_document_type',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'project_decision_package_document_type',
    @source_query_template = 'SELECT *
FROM public.project_decision_package_document_type
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'project_decision_package_document_type_code',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.regional_contact',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'regional_contact',
    @source_query_template = 'SELECT *
FROM public.regional_contact',
    @watermark_column = '',
    @primary_key = 'regional_contact_type_code',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.activity_detail',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'activity_detail',
    @source_query_template = 'SELECT *
FROM public.activity_detail
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'activity_detail_id',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds_nris',
    @source_system = 'mds',
    @source_entity = 'nris.location',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'nris_location',
    @source_query_template = 'SELECT *
FROM nris.location',
    @watermark_column = '',
    @primary_key = NULL,
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.ams_final_application_document_type',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'ams_final_application_document_type',
    @source_query_template = 'SELECT *
FROM public.ams_final_application_document_type
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'ams_final_application_document_type_code',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.mine_report_permit_requirement_version',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mine_report_permit_requirement_version',
    @source_query_template = 'SELECT *
FROM public.mine_report_permit_requirement_version
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'mine_report_permit_requirement_id',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.notice_of_work_tier',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'notice_of_work_tier',
    @source_query_template = 'SELECT *
FROM public.notice_of_work_tier
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'notice_of_work_tier_code',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.party',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'party',
    @source_query_template = 'SELECT *
FROM public.party
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'party_guid',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'MTOPROD',
    @source_entity = 'MTA.MTA_TENURE_EVENT_XREF',
    @source_connection_string = 'nrkdb02.bcgov:1521/mtoprod.nrs.bcgov',
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net/',
    @target_schema = 'raw/parquet',
    @target_table = 'MTA_TENURE_EVENT_XREF',
    @source_query_template = '
SELECT *
FROM MTA.MTA_TENURE t
INNER JOIN MTA.MTA_TENURE_EVENT_XREF x
    ON t.TENURE_NUMBER_ID = x.TENURE_NUMBER_ID
INNER JOIN MTA.MTA_EVENT e
    ON x.EVENT_NUMBER_ID = e.EVENT_NUMBER_ID',
    @watermark_column = 'TENURE_NUMBER_ID',
    @primary_key = NULL,
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.mine_incident_document_xref',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mine_incident_document_xref',
    @source_query_template = 'SELECT *
FROM public.mine_incident_document_xref',
    @watermark_column = '',
    @primary_key = 'mine_incident_document_xref_guid',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.project_summary_document_xref',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'project_summary_document_xref',
    @source_query_template = 'SELECT *
FROM public.project_summary_document_xref',
    @watermark_column = '',
    @primary_key = 'project_summary_document_xref_guid',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'MTOPROD',
    @source_entity = 'MTA.MTA_EVENT',
    @source_connection_string = 'nrkdb02.bcgov:1521/mtoprod.nrs.bcgov',
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net/',
    @target_schema = 'raw/parquet',
    @target_table = 'MTA_EVENT',
    @source_query_template = 'SELECT * FROM MTA.MTA_EVENT',
    @watermark_column = 'EVENT_NUMBER_ID',
    @primary_key = NULL,
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.mine_document_bundle',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mine_document_bundle',
    @source_query_template = 'SELECT *
FROM public.mine_document_bundle
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'bundle_id',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.mine_report_category',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mine_report_category',
    @source_query_template = 'SELECT *
FROM public.mine_report_category
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'mine_report_category',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.unit_type',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'unit_type',
    @source_query_template = 'SELECT *
FROM public.unit_type
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'unit_type_code',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.mine_report',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mine_report',
    @source_query_template = 'SELECT *
FROM public.mine_report
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'mine_report_id',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.activity_type',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'activity_type',
    @source_query_template = 'SELECT *
FROM public.activity_type
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'activity_type_code',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.notice_of_departure_contact',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'notice_of_departure_contact',
    @source_query_template = 'SELECT *
FROM public.notice_of_departure_contact
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'nod_contact_guid',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.project_summary_authorization',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'project_summary_authorization',
    @source_query_template = 'SELECT *
FROM public.project_summary_authorization
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'project_summary_authorization_guid',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.minespace_user_document_xref',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'minespace_user_document_xref',
    @source_query_template = 'SELECT *
FROM public.minespace_user_document_xref',
    @watermark_column = '',
    @primary_key = 'minespace_user_document_xref_guid',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.minespace_user_version',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'minespace_user_version',
    @source_query_template = 'SELECT *
FROM public.minespace_user_version
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'user_id',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.mine_tenure_type_code',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mine_tenure_type_code',
    @source_query_template = 'SELECT *
FROM public.mine_tenure_type_code
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'mine_tenure_type_code',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.now_application_identity',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'now_application_identity',
    @source_query_template = 'SELECT *
FROM public.now_application_identity
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'now_application_guid',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.project_summary_status_code',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'project_summary_status_code',
    @source_query_template = 'SELECT *
FROM public.project_summary_status_code
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'project_summary_status_code',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.variance',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'variance',
    @source_query_template = 'SELECT *
FROM public.variance
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'variance_id',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.major_mine_application_document_subtype',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'major_mine_application_document_subtype',
    @source_query_template = 'SELECT *
FROM public.major_mine_application_document_subtype
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'major_mine_application_document_subtype_code',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.explosives_permit_amendment_document_xref',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'explosives_permit_amendment_document_xref',
    @source_query_template = 'SELECT *
FROM public.explosives_permit_amendment_document_xref',
    @watermark_column = '',
    @primary_key = 'explosives_permit_amendment_document_xref_guid',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.email_tracking',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'email_tracking',
    @source_query_template = 'SELECT *
FROM public.email_tracking
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'email_tracking_guid',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.idir_user_detail',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'idir_user_detail',
    @source_query_template = 'SELECT *
FROM public.idir_user_detail
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'idir_user_detail_id',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.mine_report_req_permit_condition_xref_version',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mine_report_req_permit_condition_xref_version',
    @source_query_template = 'SELECT *
FROM public.mine_report_req_permit_condition_xref_version
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'mine_report_req_permit_condition_xref_guid',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.mine_report_permit_requirement',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mine_report_permit_requirement',
    @source_query_template = 'SELECT *
FROM public.mine_report_permit_requirement
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'mine_report_permit_requirement_id',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.transaction',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'transaction',
    @source_query_template = 'SELECT *
FROM public.transaction',
    @watermark_column = '',
    @primary_key = 'id',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.mine_type',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mine_type',
    @source_query_template = 'SELECT *
FROM public.mine_type
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'mine_type_guid',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.now_application_status',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'now_application_status',
    @source_query_template = 'SELECT *
FROM public.now_application_status
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'now_application_status_code',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.activity_summary_staging_area_detail_xref',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'activity_summary_staging_area_detail_xref',
    @source_query_template = 'SELECT *
FROM public.activity_summary_staging_area_detail_xref',
    @watermark_column = '',
    @primary_key = 'activity_summary_id',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.mine_party_appt_document_xref',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mine_party_appt_document_xref',
    @source_query_template = 'SELECT *
FROM public.mine_party_appt_document_xref',
    @watermark_column = '',
    @primary_key = 'mine_party_appt_document_xref_guid',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.government_agency_type',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'government_agency_type',
    @source_query_template = 'SELECT *
FROM public.government_agency_type
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'government_agency_type_code',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.permit_conditions_version',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'permit_conditions_version',
    @source_query_template = 'SELECT *
FROM public.permit_conditions_version
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'permit_condition_id',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.now_application_tier_version',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'now_application_tier_version',
    @source_query_template = 'SELECT *
FROM public.now_application_tier_version
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'now_application_tier_id',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.mine_region_code',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mine_region_code',
    @source_query_template = 'SELECT *
FROM public.mine_region_code
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'mine_region_code',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.mine_commodity_code',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mine_commodity_code',
    @source_query_template = 'SELECT *
FROM public.mine_commodity_code
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'mine_commodity_code',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.regions',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'regions',
    @source_query_template = 'SELECT *
FROM public.regions
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'regional_district_id',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.bond',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'bond',
    @source_query_template = 'SELECT *
FROM public.bond
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'bond_id',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.mine_party_appt',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mine_party_appt',
    @source_query_template = 'SELECT *
FROM public.mine_party_appt
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'mine_party_appt_id',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.now_application_settling_pond_xref',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'now_application_settling_pond_xref',
    @source_query_template = 'SELECT *
FROM public.now_application_settling_pond_xref',
    @watermark_column = '',
    @primary_key = NULL,
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.project',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'project',
    @source_query_template = 'SELECT *
FROM public.project
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'project_guid',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.mine',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mine',
    @source_query_template = 'SELECT
    mine_guid, create_user, create_timestamp, update_user, update_timestamp,
    mine_no, mine_name, mine_note, major_mine_ind, mine_region, deleted_ind,
    union_ind, ohsc_ind, latitude, longitude, mine_location_description,
    legacy_mms_mine_status, exemption_fee_status_code, exemption_fee_status_note,
    mms_alias, mine_no_sequence, government_agency_type_code,
    number_of_contractors, number_of_mine_employees, mine_timezone,
    geom::text AS geom
FROM public.mine
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'mine_guid',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.state_of_land',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'state_of_land',
    @source_query_template = 'SELECT *
FROM public.state_of_land',
    @watermark_column = '',
    @primary_key = 'now_application_id',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.mine_status_xref',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mine_status_xref',
    @source_query_template = 'SELECT *
FROM public.mine_status_xref
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'mine_status_xref_guid',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.explosives_permit_amendment_magazine',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'explosives_permit_amendment_magazine',
    @source_query_template = 'SELECT *
FROM public.explosives_permit_amendment_magazine
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'explosives_permit_amendment_magazine_id',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.party_type_code',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'party_type_code',
    @source_query_template = 'SELECT *
FROM public.party_type_code
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'party_type_code',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.project_summary',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'project_summary',
    @source_query_template = 'SELECT *
FROM public.project_summary
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'project_summary_guid',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.information_requirements_table_status_code',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'information_requirements_table_status_code',
    @source_query_template = 'SELECT *
FROM public.information_requirements_table_status_code
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'information_requirements_table_status_code',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.bond_status',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'bond_status',
    @source_query_template = 'SELECT *
FROM public.bond_status
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'bond_status_code',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.explosives_permit_magazine',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'explosives_permit_magazine',
    @source_query_template = 'SELECT *
FROM public.explosives_permit_magazine
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'explosives_permit_magazine_id',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.standard_permit_conditions',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'standard_permit_conditions',
    @source_query_template = 'SELECT *
FROM public.standard_permit_conditions
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'standard_permit_condition_id',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds_nris',
    @source_system = 'mds',
    @source_entity = 'nris.activity',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'nris_activity',
    @source_query_template = 'SELECT *
FROM nris.activity',
    @watermark_column = 'update_timestamp',
    @primary_key = NULL,
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.tmp1',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'tmp1',
    @source_query_template = 'SELECT *
FROM public.tmp1',
    @watermark_column = '',
    @primary_key = NULL,
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.application_source_type_code',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'application_source_type_code',
    @source_query_template = 'SELECT *
FROM public.application_source_type_code
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'application_source_type_code',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.application_type_code',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'application_type_code',
    @source_query_template = 'SELECT *
FROM public.application_type_code
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'application_type_code',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.mine_incident_determination_type',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mine_incident_determination_type',
    @source_query_template = 'SELECT *
FROM public.mine_incident_determination_type
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'mine_incident_determination_type_code',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.mine_verified_status',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mine_verified_status',
    @source_query_template = 'SELECT *
FROM public.mine_verified_status
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'mine_verified_status_id',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.project_decision_package_document_xref',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'project_decision_package_document_xref',
    @source_query_template = 'SELECT *
FROM public.project_decision_package_document_xref',
    @watermark_column = '',
    @primary_key = 'project_decision_package_document_xref_guid',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.mine_commodity_tenure_type',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mine_commodity_tenure_type',
    @source_query_template = 'SELECT *
FROM public.mine_commodity_tenure_type',
    @watermark_column = '',
    @primary_key = 'mine_commodity_code',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.project_decision_package_status_code',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'project_decision_package_status_code',
    @source_query_template = 'SELECT *
FROM public.project_decision_package_status_code
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'project_decision_package_status_code',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.celery_taskmeta',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'celery_taskmeta',
    @source_query_template = 'SELECT *
FROM public.celery_taskmeta',
    @watermark_column = '',
    @primary_key = 'id',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.permit_condition_type',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'permit_condition_type',
    @source_query_template = 'SELECT *
FROM public.permit_condition_type
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'condition_type_code',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.exploration_access',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'exploration_access',
    @source_query_template = 'SELECT *
FROM public.exploration_access',
    @watermark_column = '',
    @primary_key = 'activity_summary_id',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.mine_work_information',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mine_work_information',
    @source_query_template = 'SELECT *
FROM public.mine_work_information
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'mine_work_information_id',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.mine_report_notification',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mine_report_notification',
    @source_query_template = 'SELECT *
FROM public.mine_report_notification',
    @watermark_column = '',
    @primary_key = 'compliance_article_emli_contact_xref_guid',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.mine_report_category_xref',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mine_report_category_xref',
    @source_query_template = 'SELECT *
FROM public.mine_report_category_xref',
    @watermark_column = '',
    @primary_key = 'mine_report_category_xref_guid',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.activity_summary_building_detail_xref',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'activity_summary_building_detail_xref',
    @source_query_template = 'SELECT *
FROM public.activity_summary_building_detail_xref',
    @watermark_column = '',
    @primary_key = 'activity_summary_id',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.regional_contact_type',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'regional_contact_type',
    @source_query_template = 'SELECT *
FROM public.regional_contact_type
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'regional_contact_type_code',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.tmp2',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'tmp2',
    @source_query_template = 'SELECT *
FROM public.tmp2',
    @watermark_column = '',
    @primary_key = NULL,
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.compliance_article',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'compliance_article',
    @source_query_template = 'SELECT *
FROM public.compliance_article
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'compliance_article_id',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.mine_party_appt_type_code',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mine_party_appt_type_code',
    @source_query_template = 'SELECT *
FROM public.mine_party_appt_type_code
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'mine_party_appt_type_code',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.mine_report_comment',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mine_report_comment',
    @source_query_template = 'SELECT *
FROM public.mine_report_comment
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'mine_report_comment_id',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.exemption_fee_status',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'exemption_fee_status',
    @source_query_template = 'SELECT *
FROM public.exemption_fee_status
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'exemption_fee_status_code',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds_nris',
    @source_system = 'mds',
    @source_entity = 'nris.document',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'nris_document',
    @source_query_template = 'SELECT *
FROM nris.document',
    @watermark_column = 'update_timestamp',
    @primary_key = NULL,
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.mine_operation_status_reason_code',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mine_operation_status_reason_code',
    @source_query_template = 'SELECT *
FROM public.mine_operation_status_reason_code
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'mine_operation_status_reason_code',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.permit_extraction_task',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'permit_extraction_task',
    @source_query_template = 'SELECT *
FROM public.permit_extraction_task
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'permit_extraction_task_id',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.mine_operation_status_sub_reason_code',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mine_operation_status_sub_reason_code',
    @source_query_template = 'SELECT *
FROM public.mine_operation_status_sub_reason_code
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'mine_operation_status_sub_reason_code',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.ses_bond_staging',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'ses_bond_staging',
    @source_query_template = 'SELECT *
FROM public.ses_bond_staging',
    @watermark_column = '',
    @primary_key = NULL,
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.permit_condition_review_assignment',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'permit_condition_review_assignment',
    @source_query_template = 'SELECT *
FROM public.permit_condition_review_assignment
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'condition_review_assignment_guid',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.mine_disturbance_code',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mine_disturbance_code',
    @source_query_template = 'SELECT *
FROM public.mine_disturbance_code
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'mine_disturbance_code',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.celery_tasksetmeta',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'celery_tasksetmeta',
    @source_query_template = 'SELECT *
FROM public.celery_tasksetmeta',
    @watermark_column = '',
    @primary_key = 'id',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.information_requirements_table_document_type',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'information_requirements_table_document_type',
    @source_query_template = 'SELECT *
FROM public.information_requirements_table_document_type
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'information_requirements_table_document_type_code',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.explosives_permit_document_xref',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'explosives_permit_document_xref',
    @source_query_template = 'SELECT *
FROM public.explosives_permit_document_xref',
    @watermark_column = '',
    @primary_key = 'explosives_permit_document_xref_guid',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.mine_report_document_xref',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mine_report_document_xref',
    @source_query_template = 'SELECT *
FROM public.mine_report_document_xref',
    @watermark_column = '',
    @primary_key = 'mine_report_document_xref_guid',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.now_application_placer_xref',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'now_application_placer_xref',
    @source_query_template = 'SELECT *
FROM public.now_application_placer_xref',
    @watermark_column = '',
    @primary_key = NULL,
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.etl_location',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'etl_location',
    @source_query_template = 'SELECT *
FROM public.etl_location',
    @watermark_column = '',
    @primary_key = NULL,
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.address',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'address',
    @source_query_template = 'SELECT *
FROM public.address
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'address_id',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.mine_report_contact',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mine_report_contact',
    @source_query_template = 'SELECT *
FROM public.mine_report_contact',
    @watermark_column = '',
    @primary_key = 'mine_report_contact_id',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.irt_requirements_xref',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'irt_requirements_xref',
    @source_query_template = 'SELECT *
FROM public.irt_requirements_xref
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'irt_requirements_xref_guid',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.notice_of_departure_document_xref',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'notice_of_departure_document_xref',
    @source_query_template = 'SELECT *
FROM public.notice_of_departure_document_xref
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'nod_xref_guid',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.party_business_role_code',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'party_business_role_code',
    @source_query_template = 'SELECT *
FROM public.party_business_role_code
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'party_business_role_code',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.consequence_classification_status',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'consequence_classification_status',
    @source_query_template = 'SELECT *
FROM public.consequence_classification_status
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'consequence_classification_status_code',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.permit_condition_category_version',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'permit_condition_category_version',
    @source_query_template = 'SELECT *
FROM public.permit_condition_category_version
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'condition_category_code',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.ams_final_application_version',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'ams_final_application_version',
    @source_query_template = 'SELECT *
FROM public.ams_final_application_version
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'ams_final_application_guid',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.mine_incident_category',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mine_incident_category',
    @source_query_template = 'SELECT *
FROM public.mine_incident_category
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'mine_incident_category_code',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.mine_operation_status_code',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mine_operation_status_code',
    @source_query_template = 'SELECT *
FROM public.mine_operation_status_code
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'mine_operation_status_code',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.now_application_progress_status',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'now_application_progress_status',
    @source_query_template = 'SELECT *
FROM public.now_application_progress_status
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'application_progress_status_code',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.project_summary_authorization_type',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'project_summary_authorization_type',
    @source_query_template = 'SELECT *
FROM public.project_summary_authorization_type
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'project_summary_authorization_type',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.major_mine_application',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'major_mine_application',
    @source_query_template = 'SELECT *
FROM public.major_mine_application
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'major_mine_application_guid',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.dam_version',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'dam_version',
    @source_query_template = 'SELECT *
FROM public.dam_version
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'dam_guid',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.major_mine_application_status_code',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'major_mine_application_status_code',
    @source_query_template = 'SELECT *
FROM public.major_mine_application_status_code
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'major_mine_application_status_code',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.idir_membership',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'idir_membership',
    @source_query_template = 'SELECT *
FROM public.idir_membership
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'idir_membership_id',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.underground_exploration',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'underground_exploration',
    @source_query_template = 'SELECT *
FROM public.underground_exploration',
    @watermark_column = '',
    @primary_key = 'activity_summary_id',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.now_application_permit_type',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'now_application_permit_type',
    @source_query_template = 'SELECT *
FROM public.now_application_permit_type
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'now_application_permit_type_code',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.mine_status',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mine_status',
    @source_query_template = 'SELECT *
FROM public.mine_status
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'mine_status_guid',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.major_mine_application_document_xref',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'major_mine_application_document_xref',
    @source_query_template = 'SELECT *
FROM public.major_mine_application_document_xref',
    @watermark_column = '',
    @primary_key = 'major_mine_application_document_xref_guid',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.mine_permit_xref',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mine_permit_xref',
    @source_query_template = 'SELECT *
FROM public.mine_permit_xref
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'mine_guid',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.mine_report_definition',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mine_report_definition',
    @source_query_template = 'SELECT *
FROM public.mine_report_definition
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'mine_report_definition_id',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'nris.inspection_status',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net/',
    @target_schema = 'raw/parquet',
    @target_table = 'nris_inspection_status',
    @source_query_template = 'SELECT * FROM nris.inspection_status',
    @watermark_column = NULL,
    @primary_key = NULL,
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.mine_comment',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mine_comment',
    @source_query_template = 'SELECT *
FROM public.mine_comment
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'mine_comment_id',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.permit_condition_tag_xref',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'permit_condition_tag_xref',
    @source_query_template = 'SELECT *
FROM public.permit_condition_tag_xref
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'permit_condition_tag_xref_guid',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.application_reason_code_xref',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'application_reason_code_xref',
    @source_query_template = 'SELECT *
FROM public.application_reason_code_xref',
    @watermark_column = '',
    @primary_key = 'now_application_id',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.minespace_user_role_xref',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'minespace_user_role_xref',
    @source_query_template = 'SELECT *
FROM public.minespace_user_role_xref
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'minespace_user_role_xref_guid',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.permit_amendment_status_code',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'permit_amendment_status_code',
    @source_query_template = 'SELECT *
FROM public.permit_amendment_status_code
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'permit_amendment_status_code',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.information_requirements_table_document_xref',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'information_requirements_table_document_xref',
    @source_query_template = 'SELECT *
FROM public.information_requirements_table_document_xref',
    @watermark_column = '',
    @primary_key = 'information_requirements_table_document_xref_guid',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.mine_tailings_storage_facility_version',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mine_tailings_storage_facility_version',
    @source_query_template = 'SELECT *
FROM public.mine_tailings_storage_facility_version
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'mine_tailings_storage_facility_guid',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.project_summary_document_type',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'project_summary_document_type',
    @source_query_template = 'SELECT *
FROM public.project_summary_document_type
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'project_summary_document_type_code',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.settling_pond',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'settling_pond',
    @source_query_template = 'SELECT *
FROM public.settling_pond',
    @watermark_column = '',
    @primary_key = 'activity_summary_id',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.standard_permit_condition_tag_xref',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'standard_permit_condition_tag_xref',
    @source_query_template = 'SELECT *
FROM public.standard_permit_condition_tag_xref
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'standard_permit_condition_tag_xref_guid',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.now_application_document_xref',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'now_application_document_xref',
    @source_query_template = 'SELECT *
FROM public.now_application_document_xref
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'now_application_document_xref_guid',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.dam',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'dam',
    @source_query_template = 'SELECT *
FROM public.dam
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'dam_guid',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.tmp3',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'tmp3',
    @source_query_template = 'SELECT *
FROM public.tmp3',
    @watermark_column = '',
    @primary_key = NULL,
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.placer_operation',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'placer_operation',
    @source_query_template = 'SELECT *
FROM public.placer_operation',
    @watermark_column = '',
    @primary_key = 'activity_summary_id',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.now_application_delay_type',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'now_application_delay_type',
    @source_query_template = 'SELECT *
FROM public.now_application_delay_type
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'delay_type_code',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.sand_gravel_quarry_operation',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'sand_gravel_quarry_operation',
    @source_query_template = 'SELECT *
FROM public.sand_gravel_quarry_operation',
    @watermark_column = '',
    @primary_key = 'activity_summary_id',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.mine_incident_recommendation',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mine_incident_recommendation',
    @source_query_template = 'SELECT *
FROM public.mine_incident_recommendation
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'mine_incident_recommendation_id',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.minespace_user_role',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'minespace_user_role',
    @source_query_template = 'SELECT *
FROM public.minespace_user_role
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'minespace_user_role_code',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.mine_incident_do_subparagraph',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mine_incident_do_subparagraph',
    @source_query_template = 'SELECT *
FROM public.mine_incident_do_subparagraph',
    @watermark_column = '',
    @primary_key = 'mine_incident_id',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.document_template',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'document_template',
    @source_query_template = 'SELECT *
FROM public.document_template
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'document_template_code',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.blasting_operation',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'blasting_operation',
    @source_query_template = 'SELECT *
FROM public.blasting_operation',
    @watermark_column = '',
    @primary_key = 'now_application_id',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.activity_summary_detail_xref',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'activity_summary_detail_xref',
    @source_query_template = 'SELECT *
FROM public.activity_summary_detail_xref',
    @watermark_column = '',
    @primary_key = 'activity_summary_id',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds_nris',
    @source_system = 'mds',
    @source_entity = 'nris.contact',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'nris_contact',
    @source_query_template = 'SELECT *
FROM nris.contact',
    @watermark_column = '',
    @primary_key = NULL,
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.variance_application_status_code',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'variance_application_status_code',
    @source_query_template = 'SELECT *
FROM public.variance_application_status_code
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'variance_application_status_code',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.explosives_permit_status',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'explosives_permit_status',
    @source_query_template = 'SELECT *
FROM public.explosives_permit_status
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'explosives_permit_status_code',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.underground_exploration_type',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'underground_exploration_type',
    @source_query_template = 'SELECT *
FROM public.underground_exploration_type
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'underground_exploration_type_code',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.now_application',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'now_application',
    @source_query_template = 'SELECT *
FROM public.now_application
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'now_application_id',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.party_verifiable_credential_mines_act_permit',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'party_verifiable_credential_mines_act_permit',
    @source_query_template = 'SELECT *
FROM public.party_verifiable_credential_mines_act_permit
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'cred_exch_id',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.mine_report_submission',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mine_report_submission',
    @source_query_template = 'SELECT *
FROM public.mine_report_submission
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'mine_report_submission_id',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.project_decision_package',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'project_decision_package',
    @source_query_template = 'SELECT *
FROM public.project_decision_package
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'project_decision_package_guid',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.notice_of_work_type',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'notice_of_work_type',
    @source_query_template = 'SELECT *
FROM public.notice_of_work_type
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'notice_of_work_type_code',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.emli_contact_type',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'emli_contact_type',
    @source_query_template = 'SELECT *
FROM public.emli_contact_type
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'emli_contact_type_code',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.idir_membership_xref',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'idir_membership_xref',
    @source_query_template = 'SELECT *
FROM public.idir_membership_xref',
    @watermark_column = '',
    @primary_key = 'core_user_id',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.mine_report_definition_compliance_article_xref',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mine_report_definition_compliance_article_xref',
    @source_query_template = 'SELECT *
FROM public.mine_report_definition_compliance_article_xref
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'mine_report_definition_compliance_article_xref_guid',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.required_document_sub_category',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'required_document_sub_category',
    @source_query_template = 'SELECT *
FROM public.required_document_sub_category',
    @watermark_column = '',
    @primary_key = 'req_document_sub_category_code',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.permit_condition_status_code',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'permit_condition_status_code',
    @source_query_template = 'SELECT *
FROM public.permit_condition_status_code
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'permit_condition_status_code',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.mine_tailings_storage_facility',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mine_tailings_storage_facility',
    @source_query_template = 'SELECT *
FROM public.mine_tailings_storage_facility
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'mine_tailings_storage_facility_guid',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.now_application_review',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'now_application_review',
    @source_query_template = 'SELECT *
FROM public.now_application_review
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'now_application_review_id',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.minespace_user_request',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'minespace_user_request',
    @source_query_template = 'SELECT *
FROM public.minespace_user_request
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'minespace_user_request_id',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.flyway_schema_history',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'flyway_schema_history',
    @source_query_template = 'SELECT *
FROM public.flyway_schema_history',
    @watermark_column = '',
    @primary_key = 'installed_rank',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'nris.inspection_type',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net/',
    @target_schema = 'raw/parquet',
    @target_table = 'nris_inspection_type',
    @source_query_template = 'SELECT * FROM nris.inspection_type',
    @watermark_column = NULL,
    @primary_key = NULL,
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.spatial_ref_sys',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'spatial_ref_sys',
    @source_query_template = 'SELECT *
FROM public.spatial_ref_sys',
    @watermark_column = '',
    @primary_key = 'srid',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.application_reason_code',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'application_reason_code',
    @source_query_template = 'SELECT *
FROM public.application_reason_code
WHERE update_timestamp >= ''@from_date''
  AND update_timestamp < ''@to_date''',
    @watermark_column = 'update_timestamp',
    @primary_key = 'application_reason_code',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
-- MMO report (Metabase 393): mine + permit view used by fact_permit_bond and fact_major_mine_permit
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'public.mine_summary_view',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mine_summary_view',
    @source_query_template = 'SELECT *
FROM public.mine_summary_view',
    @watermark_column = '',
    @primary_key = NULL,
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- NRIS orders + attendees (Inspections Enhanced report, Oct 2026).
-- Small tables with no update_timestamp, so daily FULL loads like nris.inspection.
-- Orders link to inspections through inspected_location; attendee_type 8 = First Nations.
-- nris.inspected_location: links each order to its inspection
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'nris.inspected_location',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'nris_inspected_location',
    @source_query_template = 'SELECT *
FROM nris.inspected_location',
    @watermark_column = '',
    @primary_key = 'inspected_location_id',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
-- nris.order_stop_detail: stop orders: status, response, completion date
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'nris.order_stop_detail',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'nris_order_stop_detail',
    @source_query_template = 'SELECT *
FROM nris.order_stop_detail',
    @watermark_column = '',
    @primary_key = 'order_stop_detail_id',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
-- nris.order_warning_detail: warning orders
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'nris.order_warning_detail',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'nris_order_warning_detail',
    @source_query_template = 'SELECT *
FROM nris.order_warning_detail',
    @watermark_column = '',
    @primary_key = 'order_warning_detail_id',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
-- nris.order_advisory_detail: advisory orders
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'nris.order_advisory_detail',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'nris_order_advisory_detail',
    @source_query_template = 'SELECT *
FROM nris.order_advisory_detail',
    @watermark_column = '',
    @primary_key = 'order_advisory_detail_id',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
-- nris.order_request_detail: request orders: response, respond date
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'nris.order_request_detail',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'nris_order_request_detail',
    @source_query_template = 'SELECT *
FROM nris.order_request_detail',
    @watermark_column = '',
    @primary_key = 'order_request_detail_id',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
-- nris.noncompliance_legislation: non-compliance against legislation (stop orders)
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'nris.noncompliance_legislation',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'nris_noncompliance_legislation',
    @source_query_template = 'SELECT *
FROM nris.noncompliance_legislation',
    @watermark_column = '',
    @primary_key = 'noncompliance_legislation_id',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
-- nris.attendee: inspection attendees: First Nations = accompanied
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'nris.attendee',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'nris_attendee',
    @source_query_template = 'SELECT *
FROM nris.attendee',
    @watermark_column = '',
    @primary_key = 'attendee_id',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
-- nris.attendee_type: attendee type lookup
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'nris.attendee_type',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'nris_attendee_type',
    @source_query_template = 'SELECT *
FROM nris.attendee_type',
    @watermark_column = '',
    @primary_key = 'attendee_type_id',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- NRIS order-category lookups (Inspections Enhanced report, Oct 2026). Small FULL loads.
-- noncompliance_legislation joins legislation_act / legislation_act_section / compliance article.
-- nris.noncompliance_permit: permit-condition non-compliance on stop orders
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'nris.noncompliance_permit',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'nris_noncompliance_permit',
    @source_query_template = 'SELECT *
FROM nris.noncompliance_permit',
    @watermark_column = '',
    @primary_key = 'noncompliance_permit_id',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
-- nris.legislation_act: act names (Mines Act, Code)
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'nris.legislation_act',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'nris_legislation_act',
    @source_query_template = 'SELECT *
FROM nris.legislation_act',
    @watermark_column = '',
    @primary_key = 'legislation_act_id',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
-- nris.legislation_act_section: act sections
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'nris.legislation_act_section',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'nris_legislation_act_section',
    @source_query_template = 'SELECT *
FROM nris.legislation_act_section',
    @watermark_column = '',
    @primary_key = 'legislation_act_section_id',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
-- nris.legislation_compliance_article: code articles, used to group orders by category
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mds',
    @source_system = 'mds',
    @source_entity = 'nris.legislation_compliance_article',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'nris_legislation_compliance_article',
    @source_query_template = 'SELECT *
FROM nris.legislation_compliance_article',
    @watermark_column = '',
    @primary_key = 'legislation_compliance_article_id',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO;

/*
MTA ingestion pipeline control
248 procedure calls: 242 FULL and 6 INCREMENTAL.
248 procedure calls: 234 FULL and 14 INCREMENTAL.
Excluded tables: MTA.ILRR_ACQUIRER_EVENTS, MTA.SDE_LOGFILES, MTA.SDE_LOGFILE_DATA.

Configuration assumptions
  - pl_ingest_mto, the Key Vault URL, raw/parquet and the other shared
    defaults follow the example. The source system is set to mta based
    on the inventory schema. Source identifiers retain their listed case.
    Target table names are lowercase, matching the example's convention.
  - Each SELECT lists the inventory columns included for that table.
    FULL loads should replace or reconcile the target snapshot to reflect deletes.
  - INCREMENTAL calls assume pl_ingest_mto applies the watermark filter to
    the source query and performs an initial load before advancing the watermark.
    Confirm the predicate handles tied timestamps/event IDs and check the
    per-table watermark assumptions below. If hard deletes or late changes are
    possible and the pipeline cannot capture them, use FULL for those tables.
    No column named MODIFIED_DATE appears in the inventory. Update fields
    such as DATE_UPDATED and UPDATE_DATE are preferred. Entry and log dates
    are used where the table appears to record append-only rows.
  - Primary-key constraints are absent from the inventory. Populated values
    are candidates inferred from column names. An empty value means a key
    could not be inferred confidently. Confirm the source keys and any
    required composite-key format before running the registrations.

Optional primary-key lookup (run separately on Oracle if that is the source)
    SELECT c.table_name, k.position, k.column_name
    FROM all_constraints c
    JOIN all_cons_columns k
      ON k.owner = c.owner
     AND k.constraint_name = c.constraint_name
     AND k.table_name = c.table_name
    WHERE c.owner = 'MTA'
      AND c.constraint_type = 'P'
      AND c.status = 'ENABLED'
    ORDER BY c.table_name, k.position;
*/

-- MTA.MTA_ACQUIRED_TYPE_CODE
-- The notes allow inserts, updates, and deletes. Use full refresh because no change watermark or
-- delete feed is listed.
-- Columns marked Do not load: EFFECTIVE_DATE, EXPIRY_DATE.
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_ACQUIRED_TYPE_CODE',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_acquired_type_code',
    @source_query_template = 'SELECT MTA_ACQUIRED_TYPE_CODE, DESCRIPTION
FROM MTA.MTA_ACQUIRED_TYPE_CODE',
    @watermark_column = '',
    @primary_key = 'MTA_ACQUIRED_TYPE_CODE',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_ADDRESS
-- The notes allow inserts and updates. ADDRESS_ID identifies an address and would miss updates to
-- existing rows.
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_ADDRESS',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_address',
    @source_query_template = 'SELECT ADDRESS_ID, ADDRESS_LINE_1, CITY, PROVINCE_STATE, POSTAL_CODE, COUNTRY, ADDRESS_LINE_2,
       ADDRESS_LINE_3
FROM MTA.MTA_ADDRESS',
    @watermark_column = '',
    @primary_key = 'ADDRESS_ID',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_ADDRESS_TYPE
-- The notes allow inserts and updates. No last-modified column is listed.
-- Columns marked Do not load: EFFECTIVE_DATE, EXPIRY_DATE.
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_ADDRESS_TYPE',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_address_type',
    @source_query_template = 'SELECT ADDRESS_TYPE_CD, DESCRIPTION
FROM MTA.MTA_ADDRESS_TYPE',
    @watermark_column = '',
    @primary_key = 'ADDRESS_TYPE_CD',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_AGENT_PROFILE
-- The notes allow inserts, updates, and deletes. No last-modified column or delete feed is listed.
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_AGENT_PROFILE',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_agent_profile',
    @source_query_template = 'SELECT MTA_AGENT_PROF_PERMISSION_CODE, CLIENT_NUMBER_ID_HOLDER, MTA_EVENT_TYPE_CODE, CLIENT_NUMBER_ID_AGENT
FROM MTA.MTA_AGENT_PROFILE',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_AGENT_PROFILE_ACTION_CODE
-- The inventory explicitly specifies Full Load.
-- Columns marked Do not load: EFFECTIVE_DATE, EXPIRY_DATE.
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_AGENT_PROFILE_ACTION_CODE',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_agent_profile_action_code',
    @source_query_template = 'SELECT MTA_AGENT_PROFILE_ACTION_CODE, DESCRIPTION
FROM MTA.MTA_AGENT_PROFILE_ACTION_CODE',
    @watermark_column = '',
    @primary_key = 'MTA_AGENT_PROFILE_ACTION_CODE',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_AGENT_PROFILE_HIST
-- The notes describe an append-only history. Confirm event IDs advance with insert visibility and
-- that rows cannot arrive below the saved watermark.
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_AGENT_PROFILE_HIST',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_agent_profile_hist',
    @source_query_template = 'SELECT MTA_EVENT_TYPE_CODE, EVENT_NUMBER_ID, MTA_AGENT_PROF_PERMISSION_CODE
FROM MTA.MTA_AGENT_PROFILE_HIST',
    @watermark_column = 'EVENT_NUMBER_ID',
    @primary_key = '',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_AGENT_PROF_MANGMT_EVENT
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_AGENT_PROF_MANGMT_EVENT',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_agent_prof_mangmt_event',
    @source_query_template = 'SELECT EVENT_NUMBER_ID, CLIENT_NUMBER_ID_AGENT, CLIENT_NUMBER_ID_HOLDER, MTA_AGENT_PROFILE_ACTION_CODE
FROM MTA.MTA_AGENT_PROF_MANGMT_EVENT',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_AGENT_PROF_PERMISSION_CODE
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_AGENT_PROF_PERMISSION_CODE',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_agent_prof_permission_code',
    @source_query_template = 'SELECT MTA_AGENT_PROF_PERMISSION_CODE, DESCRIPTION, EFFECTIVE_DATE, EXPIRY_DATE
FROM MTA.MTA_AGENT_PROF_PERMISSION_CODE',
    @watermark_column = '',
    @primary_key = 'MTA_AGENT_PROF_PERMISSION_CODE',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_ALIEN_CLASS_CODE
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_ALIEN_CLASS_CODE',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_alien_class_code',
    @source_query_template = 'SELECT MTA_ALIEN_CLASS_CODE, DESCRIPTION, EFFECTIVE_DATE, EXPIRY_DATE, ACTIVE_STATUS
FROM MTA.MTA_ALIEN_CLASS_CODE',
    @watermark_column = '',
    @primary_key = 'MTA_ALIEN_CLASS_CODE',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_ALIEN_SAVE_EXCEPT
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_ALIEN_SAVE_EXCEPT',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_alien_save_except',
    @source_query_template = 'SELECT ALIENATION_NUMBER, MTA_RESERVATION_CODE, CLIENT_NUMBER_ID, MTA_ALIEN_TYPE_CODE,
       MTA_ALIEN_CLASS_CODE, DESCRIPTION, FILE_ID, STATUS, PROJECT_ID
FROM MTA.MTA_ALIEN_SAVE_EXCEPT',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_ALIEN_SAVE_EXCEPT_EVENT
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_ALIEN_SAVE_EXCEPT_EVENT',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_alien_save_except_event',
    @source_query_template = 'SELECT EVENT_NUMBER_ID, MTA_AUTHORITY_TYPE_CODE, ALIENATION_NUMBER, AUTHORITY_NUMBER
FROM MTA.MTA_ALIEN_SAVE_EXCEPT_EVENT',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_ALIEN_SAVE_EXCEPT_TEN_XREF
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_ALIEN_SAVE_EXCEPT_TEN_XREF',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_alien_save_except_ten_xref',
    @source_query_template = 'SELECT TENURE_NUMBER_ID, ALIENATION_NUMBER
FROM MTA.MTA_ALIEN_SAVE_EXCEPT_TEN_XREF',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_ALIEN_TYPE_CLASS_XREF
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_ALIEN_TYPE_CLASS_XREF',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_alien_type_class_xref',
    @source_query_template = 'SELECT MTA_ALIEN_TYPE_CODE, MTA_ALIEN_CLASS_CODE
FROM MTA.MTA_ALIEN_TYPE_CLASS_XREF',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_ALIEN_TYPE_CODE
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_ALIEN_TYPE_CODE',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_alien_type_code',
    @source_query_template = 'SELECT MTA_ALIEN_TYPE_CODE, DESCRIPTION, EFFECTIVE_DATE, EXPIRY_DATE, ACTIVE_STATUS
FROM MTA.MTA_ALIEN_TYPE_CODE',
    @watermark_column = '',
    @primary_key = 'MTA_ALIEN_TYPE_CODE',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_AMALGAMATION
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_AMALGAMATION',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_amalgamation',
    @source_query_template = 'SELECT CLIENT_NUMBER_ID, PERSON_ID, AMALGAMATION_DATE, FILE_NUMBER
FROM MTA.MTA_AMALGAMATION',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_AMALGAMATION_EVENT
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_AMALGAMATION_EVENT',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_amalgamation_event',
    @source_query_template = 'SELECT EVENT_NUMBER_ID, TENURE_NUMBER_ID
FROM MTA.MTA_AMALGAMATION_EVENT',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_APPLICATION
-- SUBMISSION_DATE records submission and would miss changes to APPLICATION_STATUS_CODE.
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_APPLICATION',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_application',
    @source_query_template = 'SELECT APPLICATION_ID, APPLICATION_STATUS_CODE, TENURE_NUMBER_ID, SUBMISSION_DATE
FROM MTA.MTA_APPLICATION',
    @watermark_column = '',
    @primary_key = 'APPLICATION_ID',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_APPLICATION_STATUS_CODE
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_APPLICATION_STATUS_CODE',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_application_status_code',
    @source_query_template = 'SELECT APPLICATION_STATUS_CODE, DESCRIPTION, EFFECTIVE_DATE, EXPIRY_DATE, PENDING_STATUS_IND,
       TOOLTIP_DESCRIPTION, SELECTION_ORDER
FROM MTA.MTA_APPLICATION_STATUS_CODE',
    @watermark_column = '',
    @primary_key = 'APPLICATION_STATUS_CODE',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_APPLI_EVENT
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_APPLI_EVENT',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_appli_event',
    @source_query_template = 'SELECT EVENT_NUMBER_ID, APPLICATION_STATUS_CODE_NEW, APPLICATION_STATUS_CODE_OLD, TERMS_AND_CONDITIONS,
       APPLICATION_ID
FROM MTA.MTA_APPLI_EVENT',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_AUTHORITY_TYPE_CODE
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_AUTHORITY_TYPE_CODE',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_authority_type_code',
    @source_query_template = 'SELECT MTA_AUTHORITY_TYPE_CODE, DESCRIPTION, EFFECTIVE_DATE, EXPIRY_DATE, ACTIVE_STATUS
FROM MTA.MTA_AUTHORITY_TYPE_CODE',
    @watermark_column = '',
    @primary_key = 'MTA_AUTHORITY_TYPE_CODE',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_BCGS_MAPS_MINING_DIV_XREF
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_BCGS_MAPS_MINING_DIV_XREF',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_bcgs_maps_mining_div_xref',
    @source_query_template = 'SELECT MAP_TILE, MTA_MINING_DIVISION_CODE, ACTIVE_STATUS
FROM MTA.MTA_BCGS_MAPS_MINING_DIV_XREF',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_BILL_OF_SALE_COMP_EVENT
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_BILL_OF_SALE_COMP_EVENT',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_bill_of_sale_comp_event',
    @source_query_template = 'SELECT EVENT_NUMBER_ID, EVENT_NUMBER_ID_INITIAL, ACCEPTED
FROM MTA.MTA_BILL_OF_SALE_COMP_EVENT',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_BILL_OF_SALE_EVT_TEN_XREF
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_BILL_OF_SALE_EVT_TEN_XREF',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_bill_of_sale_evt_ten_xref',
    @source_query_template = 'SELECT EVENT_NUMBER_ID, TENURE_NUMBER_ID, CURRENT_OWNERSHIP, SELL_OWNERSHIP
FROM MTA.MTA_BILL_OF_SALE_EVT_TEN_XREF',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_BILL_OF_SALE_INIT_EVENT
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_BILL_OF_SALE_INIT_EVENT',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_bill_of_sale_init_event',
    @source_query_template = 'SELECT EVENT_NUMBER_ID, CLIENT_NUMBER_ID_SELLER, CLIENT_NUMBER_ID_BUYER
FROM MTA.MTA_BILL_OF_SALE_INIT_EVENT',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_CANADIAN_STATUS_CODE
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_CANADIAN_STATUS_CODE',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_canadian_status_code',
    @source_query_template = 'SELECT MTA_CANADIAN_STATUS_CODE, DESCRIPTION, EFFECTIVE_DATE, EXPIRY_DATE, ACTIVE_STATUS
FROM MTA.MTA_CANADIAN_STATUS_CODE',
    @watermark_column = '',
    @primary_key = 'MTA_CANADIAN_STATUS_CODE',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_CARD_TYPE_CODE
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_CARD_TYPE_CODE',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_card_type_code',
    @source_query_template = 'SELECT MTA_CARD_TYPE_CODE, DESCRIPTION, EFFECTIVE_DATE, EXPIRY_DATE
FROM MTA.MTA_CARD_TYPE_CODE',
    @watermark_column = '',
    @primary_key = 'MTA_CARD_TYPE_CODE',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_CELL_REASON_CODE
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_CELL_REASON_CODE',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_cell_reason_code',
    @source_query_template = 'SELECT MTA_CELL_REASON_CODE, DESCRIPTION, EFFECTIVE_DATE, EXPIRY_DATE
FROM MTA.MTA_CELL_REASON_CODE',
    @watermark_column = '',
    @primary_key = 'MTA_CELL_REASON_CODE',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_CELL_SPAN_CODE
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_CELL_SPAN_CODE',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_cell_span_code',
    @source_query_template = 'SELECT MTA_CELL_SPAN_CODE, DESCRIPTION, EFFECTIVE_DATE, EXPIRY_DATE
FROM MTA.MTA_CELL_SPAN_CODE',
    @watermark_column = '',
    @primary_key = 'MTA_CELL_SPAN_CODE',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_CELL_STATUS_CODE
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_CELL_STATUS_CODE',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_cell_status_code',
    @source_query_template = 'SELECT MTA_CELL_STATUS_CODE, DESCRIPTION, EFFECTIVE_DATE, EXPIRY_DATE
FROM MTA.MTA_CELL_STATUS_CODE',
    @watermark_column = '',
    @primary_key = 'MTA_CELL_STATUS_CODE',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_CELL_TENURE_GRID_XREF
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_CELL_TENURE_GRID_XREF',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_cell_tenure_grid_xref',
    @source_query_template = 'SELECT CELL_KEY_ID, TENURE_NUMBER_ID
FROM MTA.MTA_CELL_TENURE_GRID_XREF',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_CG_TYPE_CODE
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_CG_TYPE_CODE',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_cg_type_code',
    @source_query_template = 'SELECT MTA_CG_TYPE_CODE, DESCRIPTION, EFFECTIVE_DATE, EXPIRY_DATE, ACTIVE_STATUS
FROM MTA.MTA_CG_TYPE_CODE',
    @watermark_column = '',
    @primary_key = 'MTA_CG_TYPE_CODE',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_CLIENT_ACTIVATION
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_CLIENT_ACTIVATION',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_client_activation',
    @source_query_template = 'SELECT CLIENT_NUMBER_ID, CLIENT_ACTIVATION_NUMBER, ACTIVATION_EXPIRY_DATE
FROM MTA.MTA_CLIENT_ACTIVATION',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_CLIENT_COMMENTS
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_CLIENT_COMMENTS',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_client_comments',
    @source_query_template = 'SELECT CLIENT_NUMBER_ID, SEQ_NO, CC_COMMENT
FROM MTA.MTA_CLIENT_COMMENTS',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_CLIENT_EVENT_XREF
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_CLIENT_EVENT_XREF',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_client_event_xref',
    @source_query_template = 'SELECT CLIENT_NUMBER_ID, EVENT_NUMBER_ID
FROM MTA.MTA_CLIENT_EVENT_XREF',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_CLIENT_FMC_TEST_RESULT
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_CLIENT_FMC_TEST_RESULT',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_client_fmc_test_result',
    @source_query_template = 'SELECT CLIENT_NUMBER_ID, TIME_STAMP, TEST_VERSION_NO, TEST_WRITTEN_DATE, TEST_PASSED_IND, DATA_ENTRY_DATE,
       MTA_OFFICER_CODE
FROM MTA.MTA_CLIENT_FMC_TEST_RESULT',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_CLIENT_TENURE_XREF
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_CLIENT_TENURE_XREF',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_client_tenure_xref',
    @source_query_template = 'SELECT TENURE_NUMBER_ID, CLIENT_NUMBER_ID, TENURE_PERCENTAGE
FROM MTA.MTA_CLIENT_TENURE_XREF',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_COAL_APP_STATUS_CODE
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_COAL_APP_STATUS_CODE',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_coal_app_status_code',
    @source_query_template = 'SELECT COAL_APP_STATUS_CODE, DESCRIPTION, EFFECTIVE_DATE, EXPIRY_DATE
FROM MTA.MTA_COAL_APP_STATUS_CODE',
    @watermark_column = '',
    @primary_key = 'COAL_APP_STATUS_CODE',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_COAL_LEASE
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_COAL_LEASE',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_coal_lease',
    @source_query_template = 'SELECT TENURE_NUMBER_ID, TERM_YEARS, TERM_EXPIRY_DATE, TERMS_CONDITIONS_IND
FROM MTA.MTA_COAL_LEASE',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_COAL_LEASE_APPLICATION
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_COAL_LEASE_APPLICATION',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_coal_lease_application',
    @source_query_template = 'SELECT APPLICATION_ID, COAL_APP_STATUS_CODE, TERM_YEARS_APPLIED, TERM_YEARS_APPROVED,
       AREA_IN_HECTARES_APPLIED, AREA_IN_HECTARES_APPROVED, FILE_NUMBER, COMMENTS, EVENT_NUMBER_ID,
       APPLICATION_RECORDED_DATE, APPLICATION_EFFECTIVE_DATE, PERS_ORG_ID_AGENT_BY
FROM MTA.MTA_COAL_LEASE_APPLICATION',
    @watermark_column = '',
    @primary_key = 'APPLICATION_ID',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_COAL_LEASE_APP_EVENT
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_COAL_LEASE_APP_EVENT',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_coal_lease_app_event',
    @source_query_template = 'SELECT EVENT_NUMBER_ID, COAL_APP_STATUS_CODE, TERM_YEARS_APPLIED, TERM_YEARS_APPROVED,
       AREA_IN_HECTARES_APPLIED, AREA_IN_HECTARES_APPROVED, FILE_NUMBER, APPLICATION_COMMENTS,
       PERS_ORG_ID_AGENT_BY, APPLICATION_ID, APPLICATION_EFFECTIVE_DATE, APPLICATION_RECORDED_DATE
FROM MTA.MTA_COAL_LEASE_APP_EVENT',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_COAL_LEASE_APP_TENURE_XREF
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_COAL_LEASE_APP_TENURE_XREF',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_coal_lease_app_tenure_xref',
    @source_query_template = 'SELECT APPLICATION_ID, TENURE_NUMBER_ID
FROM MTA.MTA_COAL_LEASE_APP_TENURE_XREF',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_COAL_LICENSE
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_COAL_LICENSE',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_coal_license',
    @source_query_template = 'SELECT TENURE_NUMBER_ID, LOCATION_DESCRIPTION, APPLICATION_ID, LAND_DISTRICT_CHR, REGION_CODE,
       RENTAL_ISSUE_DATE, TERM_EXPIRY_DATE
FROM MTA.MTA_COAL_LICENSE',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_COAL_LICENSE_APPLICATION
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_COAL_LICENSE_APPLICATION',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_coal_license_application',
    @source_query_template = 'SELECT TENURE_NUMBER_ID, APPLICATION_ID, AREA_IN_HECTARES, LAND_DISTRICT_CHR, REGION_CODE,
       REAL_APPLICATION_IND, RECORDING_DATE, EFFECTIVE_DATE, PERS_ORG_ID_AGENT_BY, PROJECT_NAME,
       FILE_NUMBER, COMMENTS
FROM MTA.MTA_COAL_LICENSE_APPLICATION',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_COAL_LICENSE_EXT_DET
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_COAL_LICENSE_EXT_DET',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_coal_license_ext_det',
    @source_query_template = 'SELECT EVENT_NUMBER_ID, TENURE_NUMBER_ID, OLD_GOOD_TO_DATE, TERM_YEARS, ISSUE_DATE, UNIT_PRICE, RENTAL,
       PENALTY_PERIOD, NEW_GOOD_TO_DATE, AREA_IN_HECTARES
FROM MTA.MTA_COAL_LICENSE_EXT_DET',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_COAL_LICENSE_EXT_EVENT
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_COAL_LICENSE_EXT_EVENT',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_coal_license_ext_event',
    @source_query_template = 'SELECT EVENT_NUMBER_ID, COAL_APP_STATUS_CODE
FROM MTA.MTA_COAL_LICENSE_EXT_EVENT',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_COAL_LIC_APPL_CHANGE_GTD
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_COAL_LIC_APPL_CHANGE_GTD',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_coal_lic_appl_change_gtd',
    @source_query_template = 'SELECT EVENT_NUMBER_ID, TENURE_NUMBER_ID, AREA_IN_HECTARES, ISSUE_DATE, CURRENT_GOOD_TO_DATE,
       NUMBER_OF_DAYS, RENTAL_RATE, PRORATED_RENTAL_PER_DAY, PRORATED_RENTAL_REQUIRED,
       NEW_ANNIVERSARY_DATE, PROPOSED_GOOD_TO_DATE, APPL_STATUS_CODE, APPROVAL_EVENT_NUMBER_ID,
       APPLICATION_REVIEW_DATE
FROM MTA.MTA_COAL_LIC_APPL_CHANGE_GTD',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_COAL_LIC_APP_EVENT
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_COAL_LIC_APP_EVENT',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_coal_lic_app_event',
    @source_query_template = 'SELECT EVENT_NUMBER_ID, PROJECT_NAME, COAL_APP_STATUS_CODE, FILE_NUMBER, LAND_DISTRICT_CHR, REGION_CODE,
       RECORDING_DATE, EFFECTIVE_DATE, PERS_ORG_ID_AGENT_BY, COMMENTS, AREA_IN_HECTARES
FROM MTA.MTA_COAL_LIC_APP_EVENT',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_COAL_LIC_APP_REVIEW_EVENT
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_COAL_LIC_APP_REVIEW_EVENT',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_coal_lic_app_review_event',
    @source_query_template = 'SELECT EVENT_NUMBER_ID, OLD_COAL_APP_STATUS_CODE, NEW_COAL_APP_STATUS_CODE, OLD_AREA_IN_HECTARES,
       NEW_AREA_IN_HECTARES, LOCATION_DESCRIPTION
FROM MTA.MTA_COAL_LIC_APP_REVIEW_EVENT',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_COAL_LIC_EXT_APPRV_EVENT
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_COAL_LIC_EXT_APPRV_EVENT',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_coal_lic_ext_apprv_event',
    @source_query_template = 'SELECT EVENT_NUMBER_ID, EVENT_APPLICATION_ID, COAL_APP_STATUS_CODE
FROM MTA.MTA_COAL_LIC_EXT_APPRV_EVENT',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_COAL_LIC_LAND_DIST_XREF
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_COAL_LIC_LAND_DIST_XREF',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_coal_lic_land_dist_xref',
    @source_query_template = 'SELECT TENURE_NUMBER_ID, LAND_DISTRICT_CHR, SEQ_NUM
FROM MTA.MTA_COAL_LIC_LAND_DIST_XREF',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_COMPLAINT_EVENT
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_COMPLAINT_EVENT',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_complaint_event',
    @source_query_template = 'SELECT EVENT_NUMBER_ID, MTA_COMPLAINT_TYPE_CODE, COMPLAINT_STATUS, EVENT_NUMBER_ID_COMP_SOW
FROM MTA.MTA_COMPLAINT_EVENT',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_COMPLAINT_TYPE_CODE
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_COMPLAINT_TYPE_CODE',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_complaint_type_code',
    @source_query_template = 'SELECT MTA_COMPLAINT_TYPE_CODE, DESCRIPTION, EFFECTIVE_DATE, EXPIRY_DATE, ACTIVE_STATUS
FROM MTA.MTA_COMPLAINT_TYPE_CODE',
    @watermark_column = '',
    @primary_key = 'MTA_COMPLAINT_TYPE_CODE',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_COMP_GRID_DETAILS
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_COMP_GRID_DETAILS',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_comp_grid_details',
    @source_query_template = 'SELECT CELL_KEY_ID, EVENT_NUMBER_ID, TENURE_NUMBER_ID, COMP_DETAIL_ID
FROM MTA.MTA_COMP_GRID_DETAILS',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_CONVERSION_EVENT
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_CONVERSION_EVENT',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_conversion_event',
    @source_query_template = 'SELECT EVENT_NUMBER_ID, TENURE_NUMBER_ID
FROM MTA.MTA_CONVERSION_EVENT',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_CST_EVENT
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_CST_EVENT',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_cst_event',
    @source_query_template = 'SELECT EVENT_NUMBER_ID, MTA_CELL_STATUS_CODE, MTA_CELL_REASON_CODE, MTA_TENURE_TYPE_CODE,
       STATUS_ACTIVE_DATE
FROM MTA.MTA_CST_EVENT',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_DISTANCE_TYPE_CODE
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_DISTANCE_TYPE_CODE',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_distance_type_code',
    @source_query_template = 'SELECT MTA_DISTANCE_TYPE_CODE, DESCRIPTION, EFFECTIVE_DATE, EXPIRY_DATE, ACTIVE_STATUS
FROM MTA.MTA_DISTANCE_TYPE_CODE',
    @watermark_column = '',
    @primary_key = 'MTA_DISTANCE_TYPE_CODE',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_DISTRICT_LOT
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_DISTRICT_LOT',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_district_lot',
    @source_query_template = 'SELECT LAND_DISTRICT_CHR, LOT_NUMBER, LOT_ID
FROM MTA.MTA_DISTRICT_LOT',
    @watermark_column = '',
    @primary_key = 'LOT_ID',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_DOCUMENT_TYPE_CODE
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_DOCUMENT_TYPE_CODE',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_document_type_code',
    @source_query_template = 'SELECT MTA_DOCUMENT_TYPE_CODE, DESCRIPTION, EFFECTIVE_DATE, EXPIRY_DATE, COAL_IND
FROM MTA.MTA_DOCUMENT_TYPE_CODE',
    @watermark_column = '',
    @primary_key = 'MTA_DOCUMENT_TYPE_CODE',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_ENCUMBRANCE_EVENT
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_ENCUMBRANCE_EVENT',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_encumbrance_event',
    @source_query_template = 'SELECT EVENT_NUMBER_ID, MTA_ENCUMBRANCE_TYPE_CODE, RELEASE_DOCUMENT_NUMBER, RELEASE_COMMENTS, RELEASE_DATE
FROM MTA.MTA_ENCUMBRANCE_EVENT',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_ENCUMBRANCE_TYPE_CODE
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_ENCUMBRANCE_TYPE_CODE',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_encumbrance_type_code',
    @source_query_template = 'SELECT MTA_ENCUMBRANCE_TYPE_CODE, DESCRIPTION, EFFECTIVE_DATE, EXPIRY_DATE, ACTIVE_STATUS, COAL_IND
FROM MTA.MTA_ENCUMBRANCE_TYPE_CODE',
    @watermark_column = '',
    @primary_key = 'MTA_ENCUMBRANCE_TYPE_CODE',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_EVENT
-- The inventory lists entry, recording, and effective dates. None is identified as an update
-- timestamp for corrections or commitment changes.
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_EVENT',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_event',
    @source_query_template = 'SELECT EVENT_NUMBER_ID, PERS_ORG_ID_RECORDED_BY, MTA_OFFICE_CODE, MTA_EVENT_TYPE_CODE,
       PERS_ORG_ID_SUBMITTED_BY, EVENT_NUMBER_ID_CHILD_OF, COMMENTS, COMMITTED_IND, CORRECTION_IND,
       DATA_ENTRY_DATE, RECORDING_DATE, EFFECTIVE_DATE, RECORDER_USER_ID
FROM MTA.MTA_EVENT',
    @watermark_column = '',
    @primary_key = 'EVENT_NUMBER_ID',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_EVENT_CST_CELL_INFO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_EVENT_CST_CELL_INFO',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_event_cst_cell_info',
    @source_query_template = 'SELECT EVENT_NUMBER_ID, CELL_KEY_ID, MTA_TENURE_TYPE_CODE, OLD_CELL_STATUS_CODE, OLD_CELL_REASON_CODE,
       OLD_STATUS_ACTIVE_DATE, NEW_CELL_STATUS_CODE, NEW_CELL_REASON_CODE, NEW_STATUS_ACTIVE_DATE
FROM MTA.MTA_EVENT_CST_CELL_INFO',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_EVENT_DELETE_LOG
-- Use the entry date to load new deletion records if this log is append-only. Loading the log does
-- not itself remove rows from MTA_EVENT.
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_EVENT_DELETE_LOG',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_event_delete_log',
    @source_query_template = 'SELECT EVENT_NUMBER_ID, MTA_EVENT_TYPE_CODE, MTA_OFFICE_CODE, PERSON_ORGANIZATION_ID, COMMENTS,
       DATA_ENTRY_DATE
FROM MTA.MTA_EVENT_DELETE_LOG',
    @watermark_column = '',
    @watermark_column = 'DATA_ENTRY_DATE',
    @primary_key = '',
    @load_type = 'FULL',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_EVENT_DOC_ATTACHMENT
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_EVENT_DOC_ATTACHMENT',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_event_doc_attachment',
    @source_query_template = 'SELECT EVENT_NUMBER_ID, DOC_ATTACHMENT_ID, ATTACHMENT_TYPE, ATTACHMENT_FILE, FILE_NAME
FROM MTA.MTA_EVENT_DOC_ATTACHMENT',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_EVENT_FMC_CORPORATE_TEST
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_EVENT_FMC_CORPORATE_TEST',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_event_fmc_corporate_test',
    @source_query_template = 'SELECT EVENT_NUMBER_ID, MO_TYPE, CORPORATE_NAME, PHONE_NUMBER, REG_UNDER_COMPANY_ACT_IND,
       REG_TRUST_COMPANY_ACT_IND, REG_INSURANCE_ACT_IND, REG_IN_BRITISH_COLUMBIA_IND,
       REG_CHARTERED_BANK_IND, REG_EXTRA_PROVINCIALLY_IND, EMAIL_ADDRESS, FAX_NUMBER,
       BUSINESS_REGISTRATION_NUMBER
FROM MTA.MTA_EVENT_FMC_CORPORATE_TEST',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_EVENT_FMC_INDIVIDUAL_TEST
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_EVENT_FMC_INDIVIDUAL_TEST',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_event_fmc_individual_test',
    @source_query_template = 'SELECT EVENT_NUMBER_ID, FIRST_NAME, LAST_NAME, AGE_OVER_18_IND, AGE_OVER_65_IND, ADDRESS_RELEASE_IND,
       PHONE_NUMBER, SECOND_NAME, CANADA_RESIDENT_IND, CANADIAN_CITIZEN_IND, AUTHORIZED_TO_WORK_IND,
       FMC_BY_ORDER_OF_GC_IND, FAX_NUMBER, EMAIL_ADDRESS, PUBLIC_PHONE_NUMBER, PUBLIC_FAX_NUMBER,
       PUBLIC_EMAIL_ADDRESS
FROM MTA.MTA_EVENT_FMC_INDIVIDUAL_TEST',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_EVENT_FMC_PARTNER_TEST
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_EVENT_FMC_PARTNER_TEST',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_event_fmc_partner_test',
    @source_query_template = 'SELECT EVENT_NUMBER_ID, MO_TYPE, PARTNERSHIP_NAME, PARTNERSHIP_REGISTERED_IND, CANADA_RESIDENT_IND,
       PARTNER_REG_COMPANY_IND, ADDRESS_RELEASE_IND, PHONE_NUMBER, CANADIAN_CITIZEN_IND,
       AUTHORIZED_TO_WORK_IND, FMC_BY_ORDER_OF_GC_IND, FAX_NUMBER, EMAIL_ADDRESS,
       BUSINESS_REGISTRATION_NUMBER
FROM MTA.MTA_EVENT_FMC_PARTNER_TEST',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_EVENT_FN_CNSLT_SCOPE_CFG
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_EVENT_FN_CNSLT_SCOPE_CFG',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_event_fn_cnslt_scope_cfg',
    @source_query_template = 'SELECT FN_CONSULTATION_SCOPE_CODE, EVENT_TYPE_CODE
FROM MTA.MTA_EVENT_FN_CNSLT_SCOPE_CFG',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_EVENT_FN_NOTIFICATION_AREA
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_EVENT_FN_NOTIFICATION_AREA',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_event_fn_notification_area',
    @source_query_template = 'SELECT EVENT_FN_NOTIFICATION_AREA_ID, EVENT_NUMBER_ID, FN_CONSULTATION_AREA_GUID, MANUAL_NOTIFICATION_IND,
       PROCESSED_DATE
FROM MTA.MTA_EVENT_FN_NOTIFICATION_AREA',
    @watermark_column = '',
    @primary_key = 'EVENT_FN_NOTIFICATION_AREA_ID',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_EVENT_FN_NOTIFICATION_DET
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_EVENT_FN_NOTIFICATION_DET',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_event_fn_notification_det',
    @source_query_template = 'SELECT EVENT_FN_NOTIFICATION_AREA_ID, TENURE_NUMBER_ID, CLIENT_NUMBER_ID, TENURE_PERCENTAGE
FROM MTA.MTA_EVENT_FN_NOTIFICATION_DET',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_EVENT_FN_REGISTER_NOTI
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_EVENT_FN_REGISTER_NOTI',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_event_fn_register_noti',
    @source_query_template = 'SELECT EVENT_NUMBER_ID, FREQUENCY_CODE, ACTIVATE_NOTIFICATION_IND, REQUESTED_BY, RECIPIENT_NAME,
       RECIPIENT_EMAIL_ADDRESS, RECIPIENT_PHONE_NUMBER, COMMENTS, CONSULTATION_AREA_LIST,
       ACTIVATE_NOTIFICATION_DATE, FREQUENCY_INTERVAL, FN_CONSULTATION_SCOPE_CODE
FROM MTA.MTA_EVENT_FN_REGISTER_NOTI',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_EVENT_FN_REGISTER_NOT_XREF
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_EVENT_FN_REGISTER_NOT_XREF',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_event_fn_register_not_xref',
    @source_query_template = 'SELECT FN_REGISTER_NOTIFICATION_ID, EVENT_NUMBER_ID
FROM MTA.MTA_EVENT_FN_REGISTER_NOT_XREF',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_EVENT_GRID_XREF
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_EVENT_GRID_XREF',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_event_grid_xref',
    @source_query_template = 'SELECT CELL_KEY_ID, EVENT_NUMBER_ID
FROM MTA.MTA_EVENT_GRID_XREF',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_EVENT_HIST_ADDRESS
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_EVENT_HIST_ADDRESS',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_event_hist_address',
    @source_query_template = 'SELECT EVENT_NUMBER_ID, ADDRESS, CITY, PROVINCE_STATE, POSTAL_CODE, COUNTRY
FROM MTA.MTA_EVENT_HIST_ADDRESS',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_EVENT_SUBMITTER_INFO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_EVENT_SUBMITTER_INFO',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_event_submitter_info',
    @source_query_template = 'SELECT EVENT_NUMBER_ID, SUBMITTER_NAME, RECORDER_NAME
FROM MTA.MTA_EVENT_SUBMITTER_INFO',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_EVENT_SUMMARY_COST_INFO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_EVENT_SUMMARY_COST_INFO',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_event_summary_cost_info',
    @source_query_template = 'SELECT EVENT_NUMBER_ID, TOTAL_AREA, UNIT_PRICE, RENTAL, APPLICATION_FEE, PENALTY, TOTAL_COST
FROM MTA.MTA_EVENT_SUMMARY_COST_INFO',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_EVENT_TENURE_COST_INFO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_EVENT_TENURE_COST_INFO',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_event_tenure_cost_info',
    @source_query_template = 'SELECT EVENT_NUMBER_ID, TENURE_NUMBER_ID, AREA, UNIT_PRICE, RENTAL, PENALTY
FROM MTA.MTA_EVENT_TENURE_COST_INFO',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_EVENT_TENURE_GRID_XREF
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_EVENT_TENURE_GRID_XREF',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_event_tenure_grid_xref',
    @source_query_template = 'SELECT EVENT_NUMBER_ID, TENURE_NUMBER_ID, CELL_KEY_ID
FROM MTA.MTA_EVENT_TENURE_GRID_XREF',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_EVENT_TENURE_HOLDER_INFO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_EVENT_TENURE_HOLDER_INFO',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_event_tenure_holder_info',
    @source_query_template = 'SELECT EVENT_NUMBER_ID, TENURE_NUMBER_ID, CLIENT_NUMBER_ID, POPULATED_NAME, CLIENT_PERCENTAGE
FROM MTA.MTA_EVENT_TENURE_HOLDER_INFO',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_EVENT_TENURE_INFO
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_EVENT_TENURE_INFO',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_event_tenure_info',
    @source_query_template = 'SELECT EVENT_NUMBER_ID, TENURE_NUMBER_ID, CLAIM_NAME, MTA_TENURE_SUB_TYPE_CODE_ACT,
       MTA_TENURE_SUB_TYPE_CODE_NEW, MTA_TITLE_TYPE_CODE_ACT, MTA_TITLE_TYPE_CODE_NEW,
       MTA_TENURE_TYPE_CODE_ACT, MTA_TENURE_TYPE_CODE_NEW, MTA_TERMINATION_TYPE_CODE_ACT,
       MTA_TERMINATION_TYPE_CODE_NEW, ISSUE_DATE_ACT, ISSUE_DATE_NEW, GOOD_TO_DATE_ACT,
       GOOD_TO_DATE_NEW, TERMINATION_DATE_ACT, TERMINATION_DATE_NEW, AREA_IN_HECTARES_ACT,
       AREA_IN_HECTARES_NEW, TERM_YEARS_ACT, TERM_YEARS_NEW, TERM_EXPIRY_DATE_ACT,
       TERM_EXPIRY_DATE_NEW, LEGAL_DESCRIPTION_ACT, LEGAL_DESCRIPTION_NEW, TERMINATION_COMMENTS_ACT,
       TERMINATION_COMMENTS_NEW
FROM MTA.MTA_EVENT_TENURE_INFO',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_EVENT_TYPE_CODE
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_EVENT_TYPE_CODE',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_event_type_code',
    @source_query_template = 'SELECT MTA_EVENT_TYPE_CODE, DESCRIPTION, EFFECTIVE_DATE, EXPIRY_DATE, ACTIVE_STATUS, NON_REVERSABLE,
       APPL_TENURE_TYPES, REVERSABLE_IND, NOTIFICATION_EMAIL
FROM MTA.MTA_EVENT_TYPE_CODE',
    @watermark_column = '',
    @primary_key = 'MTA_EVENT_TYPE_CODE',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_EVENT_WORK_VALUE
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_EVENT_WORK_VALUE',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_event_work_value',
    @source_query_template = 'SELECT MTA_EVENT_TYPE_CODE, MTA_TENURE_SUB_TYPE_CODE, MTA_TENURE_TYPE_CODE, TENURE_AGE, WORK_AMOUNT
FROM MTA.MTA_EVENT_WORK_VALUE',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_EVENT_XREF
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_EVENT_XREF',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_event_xref',
    @source_query_template = 'SELECT EVENT_NUMBER_ID, EVENT_NUMBER_ID_LINKED
FROM MTA.MTA_EVENT_XREF',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_EXPCELLEVENT_CLIENT_XREF
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_EXPCELLEVENT_CLIENT_XREF',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_expcellevent_client_xref',
    @source_query_template = 'SELECT EVENT_NUMBER_ID, CLIENT_NUMBER_ID, PERCENTAGE
FROM MTA.MTA_EXPCELLEVENT_CLIENT_XREF',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_FMC
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_FMC',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_fmc',
    @source_query_template = 'SELECT CERTIFICATE_NUMBER, CLIENT_NUMBER_ID, FMC_ISSUE_DATE, FMC_FROM_DATE, FMC_TO_DATE,
       MTA_FMC_STATUS_CODE
FROM MTA.MTA_FMC',
    @watermark_column = '',
    @primary_key = 'CERTIFICATE_NUMBER',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_FMCA_EVENT
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_FMCA_EVENT',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_fmca_event',
    @source_query_template = 'SELECT EVENT_NUMBER_ID, CLIENT_NUMBER_ID, INVALIDATION_ID, OLD_FMC_INVALIDTN_START_DATE,
       OLD_FMC_INVALIDTN_END_DATE, NEW_FMC_INVALIDTN_START_DATE, NEW_FMC_INVALIDTN_END_DATE
FROM MTA.MTA_FMCA_EVENT',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_FMC_BKUP_20120919
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_FMC_BKUP_20120919',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_fmc_bkup_20120919',
    @source_query_template = 'SELECT CERTIFICATE_NUMBER, CLIENT_NUMBER_ID, FMC_ISSUE_DATE, FMC_FROM_DATE, FMC_TO_DATE,
       MTA_FMC_STATUS_CODE
FROM MTA.MTA_FMC_BKUP_20120919',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_FMC_CLIENT_TYPE_CODE
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_FMC_CLIENT_TYPE_CODE',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_fmc_client_type_code',
    @source_query_template = 'SELECT MTA_FMC_CLIENT_TYPE_CODE, DESCRIPTION, EFFECTIVE_DATE, EXPIRY_DATE, DISPLAY_ORDER, ACTIVE_STATUS
FROM MTA.MTA_FMC_CLIENT_TYPE_CODE',
    @watermark_column = '',
    @primary_key = 'MTA_FMC_CLIENT_TYPE_CODE',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_FMC_CORPORATE_TEST
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_FMC_CORPORATE_TEST',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_fmc_corporate_test',
    @source_query_template = 'SELECT CLIENT_NUMBER_ID, REG_UNDER_COMPANY_ACT_IND, REG_TRUST_COMPANY_ACT_IND, REG_INSURANCE_ACT_IND,
       REG_IN_BRITISH_COLUMBIA_IND, REG_CHARTERED_BANK_IND, REG_EXTRA_PROVINCIALLY_IND
FROM MTA.MTA_FMC_CORPORATE_TEST',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_FMC_EMBOSS_CONTROL
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_FMC_EMBOSS_CONTROL',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_fmc_emboss_control',
    @source_query_template = 'SELECT FMC_EMBOSS_CONTROL_ID, DATE_LAST_CARD_RUN, NUM_CARDS_TRANSMITTED
FROM MTA.MTA_FMC_EMBOSS_CONTROL',
    @watermark_column = '',
    @primary_key = 'FMC_EMBOSS_CONTROL_ID',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_FMC_INDIVIDUAL_TEST
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_FMC_INDIVIDUAL_TEST',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_fmc_individual_test',
    @source_query_template = 'SELECT CLIENT_NUMBER_ID, AGE_OVER_18_IND, AGE_OVER_65_IND, CANADA_RESIDENT_IND, CANADIAN_CITIZEN_IND,
       AUTHORIZED_TO_WORK_IND, FMC_BY_ORDER_OF_GC_IND
FROM MTA.MTA_FMC_INDIVIDUAL_TEST',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_FMC_INVALIDATION
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_FMC_INVALIDATION',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_fmc_invalidation',
    @source_query_template = 'SELECT MTA_FMC_INVALIDATION_CODE, CERTIFICATE_NUMBER, FILE_ID, INVALIDATION_ISSUE_DATE,
       INVALIDATION_START_DATE, INVALIDATION_END_DATE, MTA_OFFICER_CODE, CLIENT_NUMBER_ID,
       INVALIDATION_ID
FROM MTA.MTA_FMC_INVALIDATION',
    @watermark_column = '',
    @primary_key = 'INVALIDATION_ID',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_FMC_INVALIDATION_CODE
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_FMC_INVALIDATION_CODE',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_fmc_invalidation_code',
    @source_query_template = 'SELECT MTA_FMC_INVALIDATION_CODE, DESCRIPTION, EFFECTIVE_DATE, EXPIRY_DATE, SUSPEND_CLIENT_IND,
       ACTIVE_STATUS
FROM MTA.MTA_FMC_INVALIDATION_CODE',
    @watermark_column = '',
    @primary_key = 'MTA_FMC_INVALIDATION_CODE',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_FMC_PARTNERSHIP_TEST
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_FMC_PARTNERSHIP_TEST',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_fmc_partnership_test',
    @source_query_template = 'SELECT CLIENT_NUMBER_ID, PARTNERSHIP_REGISTERED_IND, CANADA_RESIDENT_IND, PARTNER_REG_COMPANY_IND,
       CANADIAN_CITIZEN_IND, AUTHORIZED_TO_WORK_IND, FMC_BY_ORDER_OF_GC_IND
FROM MTA.MTA_FMC_PARTNERSHIP_TEST',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_FMC_STATUS_CODE
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_FMC_STATUS_CODE',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_fmc_status_code',
    @source_query_template = 'SELECT MTA_FMC_STATUS_CODE, DESCRIPTION, EFFECTIVE_DATE, EXPIRY_DATE, ACTIVE_STATUS
FROM MTA.MTA_FMC_STATUS_CODE',
    @watermark_column = '',
    @primary_key = 'MTA_FMC_STATUS_CODE',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_FN_CONSULTATION_AREA
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_FN_CONSULTATION_AREA',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_fn_consultation_area',
    @source_query_template = 'SELECT FN_CONSULTATION_AREA_GUID, CONSULTATION_AREA_NAME, CONSULTATION_AREA_LABEL,
       CONSULTATION_VERIFIED_AREA_IND, EFFECTIVE_DATE, EXPIRY_DATE
FROM MTA.MTA_FN_CONSULTATION_AREA',
    @watermark_column = '',
    @primary_key = 'FN_CONSULTATION_AREA_GUID',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_FN_CONSULTATION_SCOPE_CODE
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_FN_CONSULTATION_SCOPE_CODE',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_fn_consultation_scope_code',
    @source_query_template = 'SELECT FN_CONSULTATION_SCOPE_CODE, DESCRIPTION, EFFECTIVE_DATE, EXPIRY_DATE
FROM MTA.MTA_FN_CONSULTATION_SCOPE_CODE',
    @watermark_column = '',
    @primary_key = 'FN_CONSULTATION_SCOPE_CODE',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_FN_EVENT_EMAIL_NOTI
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_FN_EVENT_EMAIL_NOTI',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_fn_event_email_noti',
    @source_query_template = 'SELECT FN_EVENT_EMAIL_NOTI_ID, EVENT_NUMBER_ID, FN_REGISTER_NOTIFICATION_ID
FROM MTA.MTA_FN_EVENT_EMAIL_NOTI',
    @watermark_column = '',
    @primary_key = 'FN_EVENT_EMAIL_NOTI_ID',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_FN_EVENT_EMAIL_NOTI_DET
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_FN_EVENT_EMAIL_NOTI_DET',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_fn_event_email_noti_det',
    @source_query_template = 'SELECT FN_EVENT_EMAIL_NOTI_ID, EVENT_FN_NOTIFICATION_AREA_ID
FROM MTA.MTA_FN_EVENT_EMAIL_NOTI_DET',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_FN_NOTIFI_GEOPROC_LOG
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_FN_NOTIFI_GEOPROC_LOG',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_fn_notifi_geoproc_log',
    @source_query_template = 'SELECT EVENT_NUMBER_ID, MTA_GEOPROCESSING_STATUS_CODE, MTA_GEOPROCESSING_TYPE_CODE, SCHEDULE_DATE,
       PERSON_ORGANIZATION_ID, COMMENTS, PROCESSED_DATE, FAILURE_COUNT, REPORT_FILE
FROM MTA.MTA_FN_NOTIFI_GEOPROC_LOG',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_FN_REGISTER_NOTIFICATION
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_FN_REGISTER_NOTIFICATION',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_fn_register_notification',
    @source_query_template = 'SELECT FN_REGISTER_NOTIFICATION_ID, FREQUENCY_CODE, ACTIVATE_NOTIFICATION_IND, ACTIVATE_NOTIFICATION_DATE,
       REQUESTED_BY, RECIPIENT_NAME, RECIPIENT_EMAIL_ADDRESS, RECIPIENT_PHONE_NUMBER, COMMENTS,
       FREQUENCY_INTERVAL, FN_CONSULTATION_SCOPE_CODE
FROM MTA.MTA_FN_REGISTER_NOTIFICATION',
    @watermark_column = '',
    @primary_key = 'FN_REGISTER_NOTIFICATION_ID',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_FN_REGISTER_NOTI_AREA
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_FN_REGISTER_NOTI_AREA',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_fn_register_noti_area',
    @source_query_template = 'SELECT FN_REGISTER_NOTIFICATION_ID, FN_CONSULTATION_AREA_GUID
FROM MTA.MTA_FN_REGISTER_NOTI_AREA',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_FORFEITURE_EVENT
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_FORFEITURE_EVENT',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_forfeiture_event',
    @source_query_template = 'SELECT EVENT_NUMBER_ID, TERMINATION_DATE, TERMINATION_COMMENTS
FROM MTA.MTA_FORFEITURE_EVENT',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_FOUR_POST_CLAIM
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_FOUR_POST_CLAIM',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_four_post_claim',
    @source_query_template = 'SELECT TENURE_NUMBER_ID, COMMENCED_DATE, COMPLETED_DATE, BEARING_TO_LCP_FROM_WP, CLAIMED_UNITS_EAST,
       CLAIMED_UNITS_NORTH, CLAIMED_UNITS_SOUTH, CLAIMED_UNITS_WEST, DISTANCE_TO_LCP_FROM_WP,
       NUM_PERIMETER_POSTS_NOT_PLACED, MTA_DISTANCE_TYPE_CODE
FROM MTA.MTA_FOUR_POST_CLAIM',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_FRACTIONAL_CLAIM
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_FRACTIONAL_CLAIM',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_fractional_claim',
    @source_query_template = 'SELECT TENURE_NUMBER_ID, COMMENCED_DATE, COMPLETED_DATE, BOUNDED_ON_EAST_BY, BOUNDED_ON_NORTH_BY,
       BOUNDED_ON_SOUTH_BY, BOUNDED_ON_WEST_BY
FROM MTA.MTA_FRACTIONAL_CLAIM',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_FREQUENCY_CODE
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_FREQUENCY_CODE',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_frequency_code',
    @source_query_template = 'SELECT FREQUENCY_CODE, DESCRIPTION, EFFECTIVE_DATE, EXPIRY_DATE
FROM MTA.MTA_FREQUENCY_CODE',
    @watermark_column = '',
    @primary_key = 'FREQUENCY_CODE',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_GARMS_ERROR_CODE
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_GARMS_ERROR_CODE',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_garms_error_code',
    @source_query_template = 'SELECT MTA_GARMS_ERROR_CODE, DESCRIPTION, EFFECTIVE_DATE, EXPIRY_DATE
FROM MTA.MTA_GARMS_ERROR_CODE',
    @watermark_column = '',
    @primary_key = 'MTA_GARMS_ERROR_CODE',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_GARMS_PROCESSING_LOG
-- Confirm the first insert sets LAST_EXECUTION and every later change to the log row advances it.
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_GARMS_PROCESSING_LOG',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_garms_processing_log',
    @source_query_template = 'SELECT PROCESSING_LOG_ID, EVENT_NUMBER_ID, LAST_EXECUTION, ERROR_CODE, ERROR_MESSAGE
FROM MTA.MTA_GARMS_PROCESSING_LOG',
    @watermark_column = '',
    @watermark_column = 'LAST_EXECUTION',
    @primary_key = 'PROCESSING_LOG_ID',
    @load_type = 'FULL',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_GARMS_RECONC_SERVICE
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_GARMS_RECONC_SERVICE',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_garms_reconc_service',
    @source_query_template = 'SELECT SERVICE_ID, EVENT_NUMBER_ID, SERVICE_STATUS
FROM MTA.MTA_GARMS_RECONC_SERVICE',
    @watermark_column = '',
    @primary_key = 'SERVICE_ID',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_GARMS_TRANS_SCHEDULE
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_GARMS_TRANS_SCHEDULE',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_garms_trans_schedule',
    @source_query_template = 'SELECT EVENT_NUMBER_ID, PROCESS_PERIOD, PROCESS_TIME
FROM MTA.MTA_GARMS_TRANS_SCHEDULE',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_GEOPROCESSING_LOG
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_GEOPROCESSING_LOG',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_geoprocessing_log',
    @source_query_template = 'SELECT EVENT_NUMBER_ID, MTA_GEOPROCESSING_STATUS_CODE, MTA_GEOPROCESSING_TYPE_CODE, SCHEDULE_DATE,
       PERSON_ORGANIZATION_ID, COMMENTS, PROCESSED_DATE, FAILURE_COUNT
FROM MTA.MTA_GEOPROCESSING_LOG',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_GEOPROCESSING_STATUS_CODE
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_GEOPROCESSING_STATUS_CODE',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_geoprocessing_status_code',
    @source_query_template = 'SELECT MTA_GEOPROCESSING_STATUS_CODE, DESCRIPTION, EFFECTIVE_DATE, EXPIRY_DATE
FROM MTA.MTA_GEOPROCESSING_STATUS_CODE',
    @watermark_column = '',
    @primary_key = 'MTA_GEOPROCESSING_STATUS_CODE',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_GEOPROCESSING_TYPE_CODE
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_GEOPROCESSING_TYPE_CODE',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_geoprocessing_type_code',
    @source_query_template = 'SELECT MTA_GEOPROCESSING_TYPE_CODE, DESCRIPTION, EFFECTIVE_DATE, EXPIRY_DATE
FROM MTA.MTA_GEOPROCESSING_TYPE_CODE',
    @watermark_column = '',
    @primary_key = 'MTA_GEOPROCESSING_TYPE_CODE',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_GPS_DETAIL
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_GPS_DETAIL',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_gps_detail',
    @source_query_template = 'SELECT EVENT_DETAIL_ID, MTA_TITLE_TYPE_CODE, READING_ID, MTA_TITLE_FILTER_CODE, TENURE_NUMBER_ID,
       EVENT_NUMBER_ID, POST_ID, HEADER_IND, NOI_IND, OTHER_IND, POST_ORDER, TIME_STAMP,
       ACTUAL_DISTANCE_TYPE, ACTUAL_EASTING, ACTUAL_NORTHING, BEARING_TO_ACTUAL, CLAIMED_UNITS_EAST,
       CLAIMED_UNITS_NORTH, CLAIMED_UNITS_SOUTH, CLAIMED_UNITS_WEST, COMPLETED_DATE, DATA_FLAGS,
       DISTANCE_LEFT_OF_LOCATION_LINE, DISTANCE_RIGHT_OF_LOCATION_LIN, DISTANCE_TO_ACTUAL,
       DISTANCE_TYPE, MTI_VERIFY_DATE, MTI_VERIFY_IND
FROM MTA.MTA_GPS_DETAIL',
    @watermark_column = '',
    @primary_key = 'EVENT_DETAIL_ID',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_GPS_DETAIL_DIST_TYP_XREF
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_GPS_DETAIL_DIST_TYP_XREF',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_gps_detail_dist_typ_xref',
    @source_query_template = 'SELECT MTA_DISTANCE_TYPE_CODE, EVENT_DETAIL_ID, GDDTX_TYPE
FROM MTA.MTA_GPS_DETAIL_DIST_TYP_XREF',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_GPS_EVENT
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_GPS_EVENT',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_gps_event',
    @source_query_template = 'SELECT EVENT_NUMBER_ID, MTA_SURVEY_TYPE_CODE, CLIENT_NUMBER_ID, EVENT_NUMBER_ID_TRIGGERS,
       DATA_COLLECTION_END, DATA_COLLECTION_START, DATUM, GPS_CONSULTANT, POSTED_IND
FROM MTA.MTA_GPS_EVENT',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_GPS_READING
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_GPS_READING',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_gps_reading',
    @source_query_template = 'SELECT READING_ID, EASTING, NORTHING
FROM MTA.MTA_GPS_READING',
    @watermark_column = '',
    @primary_key = 'READING_ID',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_GRID_LOCK_STATUS
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_GRID_LOCK_STATUS',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_grid_lock_status',
    @source_query_template = 'SELECT CELL_KEY_ID, MTA_TENURE_TYPE_CODE, CLIENT_NUMBER_ID, SESSION_ID, LOCK_TIMESTAMP
FROM MTA.MTA_GRID_LOCK_STATUS',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_HOLIDAY_CODE
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_HOLIDAY_CODE',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_holiday_code',
    @source_query_template = 'SELECT HOLIDAY_ID, HOLIDAY_DATE, DESCRIPTION, EFFECTIVE_DATE, EXPIRY_DATE
FROM MTA.MTA_HOLIDAY_CODE',
    @watermark_column = '',
    @primary_key = 'HOLIDAY_ID',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_INCLUSION_EVENT
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_INCLUSION_EVENT',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_inclusion_event',
    @source_query_template = 'SELECT EVENT_NUMBER_ID, INCLUSION_TYPE
FROM MTA.MTA_INCLUSION_EVENT',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_LEASE_APP_EVENT
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_LEASE_APP_EVENT',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_lease_app_event',
    @source_query_template = 'SELECT EVENT_NUMBER_ID, LAND_DISTRICT_CHR, MTA_LEASE_APP_STATUS_CODE, MTA_TENURE_TYPE_CODE, SURVEYED_AREA,
       LOT_NUMBER, COMMENTS
FROM MTA.MTA_LEASE_APP_EVENT',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_LEASE_APP_STATUS_CODE
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_LEASE_APP_STATUS_CODE',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_lease_app_status_code',
    @source_query_template = 'SELECT MTA_LEASE_APP_STATUS_CODE, DESCRIPTION, EFFECTIVE_DATE, EXPIRY_DATE
FROM MTA.MTA_LEASE_APP_STATUS_CODE',
    @watermark_column = '',
    @primary_key = 'MTA_LEASE_APP_STATUS_CODE',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_LEASE_EXTENSION_EVENT
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_LEASE_EXTENSION_EVENT',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_lease_extension_event',
    @source_query_template = 'SELECT EVENT_NUMBER_ID, OLD_TERM_EXPIRY_DATE, TERM_YEARS, MTA_LEASE_APP_STATUS_CODE, OLD_TERM_YEARS
FROM MTA.MTA_LEASE_EXTENSION_EVENT',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_LEASE_ISSUANCE_EVENT
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_LEASE_ISSUANCE_EVENT',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_lease_issuance_event',
    @source_query_template = 'SELECT EVENT_NUMBER_ID, MTA_LEASE_APP_STATUS_CODE, MTA_TENURE_TYPE_CODE, LAND_DISTRICT_CHR, SURVEYED_AREA,
       LOT_NUMBER, COMMENTS
FROM MTA.MTA_LEASE_ISSUANCE_EVENT',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_LEASE_PAYMENT_EVENT
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_LEASE_PAYMENT_EVENT',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_lease_payment_event',
    @source_query_template = 'SELECT EVENT_NUMBER_ID, AMOUNT, NEW_GOOD_TO_DATE, OLD_GOOD_TO_DATE
FROM MTA.MTA_LEASE_PAYMENT_EVENT',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_LOT
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_LOT',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_lot',
    @source_query_template = 'SELECT LOT_ID, MTA_LOT_REVIEWED_CODE, MTA_LOT_STATUS_CODE, MTA_LOT_METHOD_CODE, MTA_LOT_SURVEY_TYPE_CODE,
       MTA_LOT_CLASS_CODE, MTA_MINING_DIVISION_CODE, MTA_CG_TYPE_CODE, TENURE_NUMBER_ID, LOT_NAME,
       LOT_MINERALS, ON_MAP, MAP_TYPE, AREA_IN_HECTARES, CROWN_GRANT_DATE,
       CROWN_GRANT_REVERSION_DATE, DATE_OPEN, CANCEL_DATE, CG_NUMBER, PIN, CROWN_LANDS_PIN,
       LANDS_TITLE_PIN, FOLIO, LATITUDE_DEG, LATITUDE_MIN, LATITUDE_SEC, LONGITUDE_DEG,
       LONGITUDE_MIN, LONGITUDE_SEC, SG_ADVISED_DATE, SUBDIVIDED_IND, SUPERIMPOSED_IND
FROM MTA.MTA_LOT',
    @watermark_column = '',
    @primary_key = 'LOT_ID',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_LOTSTATCHG_STATCD_XREF
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_LOTSTATCHG_STATCD_XREF',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_lotstatchg_statcd_xref',
    @source_query_template = 'SELECT EVENT_NUMBER_ID, MTA_LOT_STATUS_CODE, LSCX_TYPE
FROM MTA.MTA_LOTSTATCHG_STATCD_XREF',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_LOT_BCGS_MAPS_XREF
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_LOT_BCGS_MAPS_XREF',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_lot_bcgs_maps_xref',
    @source_query_template = 'SELECT LOT_ID, MAP_TILE, SEQ_NUM, QUADRANT
FROM MTA.MTA_LOT_BCGS_MAPS_XREF',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_LOT_CLASS_CODE
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_LOT_CLASS_CODE',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_lot_class_code',
    @source_query_template = 'SELECT MTA_LOT_CLASS_CODE, DESCRIPTION, EFFECTIVE_DATE, EXPIRY_DATE, ACTIVE_STATUS
FROM MTA.MTA_LOT_CLASS_CODE',
    @watermark_column = '',
    @primary_key = 'MTA_LOT_CLASS_CODE',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_LOT_METHOD_CODE
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_LOT_METHOD_CODE',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_lot_method_code',
    @source_query_template = 'SELECT MTA_LOT_METHOD_CODE, DESCRIPTION, EFFECTIVE_DATE, EXPIRY_DATE, ACTIVE_STATUS
FROM MTA.MTA_LOT_METHOD_CODE',
    @watermark_column = '',
    @primary_key = 'MTA_LOT_METHOD_CODE',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_LOT_NOTES
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_LOT_NOTES',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_lot_notes',
    @source_query_template = 'SELECT LOT_ID, NOTE_SEQ, NOTE_TEXT
FROM MTA.MTA_LOT_NOTES',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_LOT_NTS_MAPS_XREF
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_LOT_NTS_MAPS_XREF',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_lot_nts_maps_xref',
    @source_query_template = 'SELECT LOT_ID, MAP_TILE, QUADRANT, SEQ_NUM
FROM MTA.MTA_LOT_NTS_MAPS_XREF',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_LOT_PERIMETER
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_LOT_PERIMETER',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_lot_perimeter',
    @source_query_template = 'SELECT LOT_ID, LOT_PER_ID
FROM MTA.MTA_LOT_PERIMETER',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_LOT_REVIEWED_CODE
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_LOT_REVIEWED_CODE',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_lot_reviewed_code',
    @source_query_template = 'SELECT MTA_LOT_REVIEWED_CODE, DESCRIPTION, EFFECTIVE_DATE, EXPIRY_DATE, ACTIVE_STATUS
FROM MTA.MTA_LOT_REVIEWED_CODE',
    @watermark_column = '',
    @primary_key = 'MTA_LOT_REVIEWED_CODE',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_LOT_STATUS_CHANGE_EVENT
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_LOT_STATUS_CHANGE_EVENT',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_lot_status_change_event',
    @source_query_template = 'SELECT EVENT_NUMBER_ID, LOT_ID
FROM MTA.MTA_LOT_STATUS_CHANGE_EVENT',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_LOT_STATUS_CODE
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_LOT_STATUS_CODE',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_lot_status_code',
    @source_query_template = 'SELECT MTA_LOT_STATUS_CODE, DESCRIPTION, EFFECTIVE_DATE, EXPIRY_DATE, ACTIVE_STATUS
FROM MTA.MTA_LOT_STATUS_CODE',
    @watermark_column = '',
    @primary_key = 'MTA_LOT_STATUS_CODE',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_LOT_SURVEY_TYPE_CODE
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_LOT_SURVEY_TYPE_CODE',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_lot_survey_type_code',
    @source_query_template = 'SELECT MTA_LOT_SURVEY_TYPE_CODE, DESCRIPTION, EFFECTIVE_DATE, EXPIRY_DATE, ACTIVE_STATUS
FROM MTA.MTA_LOT_SURVEY_TYPE_CODE',
    @watermark_column = '',
    @primary_key = 'MTA_LOT_SURVEY_TYPE_CODE',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_LPM_SPREADSHEET_EVENT
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_LPM_SPREADSHEET_EVENT',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_lpm_spreadsheet_event',
    @source_query_template = 'SELECT EVENT_NUMBER_ID, EVENT_NUMBER_ID_TRIGGERS, APP_FILE_NUMBER, COMMENTS, PRINTING_DATE, RECORDING_DATE
FROM MTA.MTA_LPM_SPREADSHEET_EVENT',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_LPM_SPREADSHEET_TEN_XREF
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_LPM_SPREADSHEET_TEN_XREF',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_lpm_spreadsheet_ten_xref',
    @source_query_template = 'SELECT TENURE_NUMBER_ID, EVENT_NUMBER_ID
FROM MTA.MTA_LPM_SPREADSHEET_TEN_XREF',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_MAPPING_OPERATION_DETAIL
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_MAPPING_OPERATION_DETAIL',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_mapping_operation_detail',
    @source_query_template = 'SELECT MAP_REQUEST_ID, EVENT_NUMBER_ID, MTA_MINING_DIVISION_CODE, SITE_NUMBER_ID, TENURE_NUMBER_ID,
       REVISION_NUMBER
FROM MTA.MTA_MAPPING_OPERATION_DETAIL',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_MAPPING_OPERATION_EVENT
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_MAPPING_OPERATION_EVENT',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_mapping_operation_event',
    @source_query_template = 'SELECT EVENT_NUMBER_ID, OPERATION_TYPE, LAYER_TYPE
FROM MTA.MTA_MAPPING_OPERATION_EVENT',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_MEM_CLIENT
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_MEM_CLIENT',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_mem_client',
    @source_query_template = 'SELECT CLIENT_NUMBER_ID, MTA_FMC_CLIENT_TYPE_CODE, CARD_TRANSMITTED, ADDRESS_REQUIRED,
       ADDRESS_RELEASE_OKAY, PERSON_ORGANIZATION_ID, CLIENT_NUMBER_ID_AMALGMTD_TO,
       CLIENT_DATE_OF_BIRTH, DATE_CARD_TRANSMITTED, TERMINATED_DATE
FROM MTA.MTA_MEM_CLIENT',
    @watermark_column = '',
    @primary_key = 'CLIENT_NUMBER_ID',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_MESSAGE_BOARD
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_MESSAGE_BOARD',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_message_board',
    @source_query_template = 'SELECT MESSAGE_BOARD_ID, MTA_MESSAGE_TYPE_CODE, MTA_SENDER_TYPE_CODE, SENT_DATE, ACTIVE_STATUS,
       EVENT_NUMBER_ID, MESSAGE_SUBJECT, MESSAGE_TEXT
FROM MTA.MTA_MESSAGE_BOARD',
    @watermark_column = '',
    @primary_key = 'MESSAGE_BOARD_ID',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_MESSAGE_POSTINGS_XREF
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_MESSAGE_POSTINGS_XREF',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_message_postings_xref',
    @source_query_template = 'SELECT MESSAGE_BOARD_ID, MESSAGE_POSTED_ID, ACTIVE_STATUS, GROUP_ID, PERSON_ORGANIZATION_ID, REMOVED_DATE,
       SHOWED_DATE
FROM MTA.MTA_MESSAGE_POSTINGS_XREF',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_MESSAGE_TYPE_CODE
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_MESSAGE_TYPE_CODE',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_message_type_code',
    @source_query_template = 'SELECT MTA_MESSAGE_TYPE_CODE, DESCRIPTION, EFFECTIVE_DATE, EXPIRY_DATE, DISPLAY_ORDER
FROM MTA.MTA_MESSAGE_TYPE_CODE',
    @watermark_column = '',
    @primary_key = 'MTA_MESSAGE_TYPE_CODE',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_MIDA_MTO_CLIENT_MAPPING
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_MIDA_MTO_CLIENT_MAPPING',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_mida_mto_client_mapping',
    @source_query_template = 'SELECT MIDA_CLIENT_NUMBER, DATE_ADDED, CLIENT_NUMBER_ID
FROM MTA.MTA_MIDA_MTO_CLIENT_MAPPING',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_MIDA_REP_CLIENT_LOG
-- Confirm DATE_UPDATED is populated on insert and advanced on each update. DATE_ADDED alone would
-- miss updates.
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_MIDA_REP_CLIENT_LOG',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_mida_rep_client_log',
    @source_query_template = 'SELECT DATE_ADDED, DATE_UPDATED, CLIENT_NUMBER_ID
FROM MTA.MTA_MIDA_REP_CLIENT_LOG',
    @watermark_column = 'DATE_UPDATED',
    @primary_key = '',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_MIDA_REP_ERROR_LOG
-- Confirm error rows are appended with a non-null log timestamp and existing error rows are
-- immutable.
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_MIDA_REP_ERROR_LOG',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_mida_rep_error_log',
    @source_query_template = 'SELECT LOG_TIME, SQL_ERROR_CODE, SQL_ERRM, ADDITIONAL_ERROR_INFO, OBJECT_1_COLUMN_NAME, OBJECT_1_ID,
       OBJECT_2_COLUMN_NAME, OBJECT_2_ID, OBJECT_3_COLUMN_NAME, OBJECT_3_ID, PACKAGE_NAME,
       SUBROUTINE, SUBROUTINE_SUBSECTION
FROM MTA.MTA_MIDA_REP_ERROR_LOG',
    @watermark_column = '',
    @watermark_column = 'LOG_TIME',
    @primary_key = '',
    @load_type = 'FULL',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_MIDA_REP_EVENT_LOG
-- Confirm DATE_UPDATED is populated on insert and advanced on each update. DATE_ADDED alone would
-- miss updates.
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_MIDA_REP_EVENT_LOG',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_mida_rep_event_log',
    @source_query_template = 'SELECT DATE_ADDED, DATE_UPDATED, EVENT_NUMBER_ID
FROM MTA.MTA_MIDA_REP_EVENT_LOG',
    @watermark_column = 'DATE_UPDATED',
    @primary_key = '',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_MIDA_REP_TENURE_LOG
-- Confirm DATE_UPDATED is populated on insert and advanced on each update. DATE_ADDED alone would
-- miss updates.
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_MIDA_REP_TENURE_LOG',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_mida_rep_tenure_log',
    @source_query_template = 'SELECT DATE_ADDED, DATE_UPDATED, TENURE_NUMBER_ID
FROM MTA.MTA_MIDA_REP_TENURE_LOG',
    @watermark_column = 'DATE_UPDATED',
    @primary_key = '',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_MINING_DIVISION_CODE
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_MINING_DIVISION_CODE',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_mining_division_code',
    @source_query_template = 'SELECT MTA_MINING_DIVISION_CODE, DESCRIPTION, EFFECTIVE_DATE, EXPIRY_DATE, ACTIVE_STATUS
FROM MTA.MTA_MINING_DIVISION_CODE',
    @watermark_column = '',
    @primary_key = 'MTA_MINING_DIVISION_CODE',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_MINING_LEASE
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_MINING_LEASE',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_mining_lease',
    @source_query_template = 'SELECT TENURE_NUMBER_ID, TERM_YEARS, TERMS_CONDITIONS_IND, TERM_EXPIRY_DATE
FROM MTA.MTA_MINING_LEASE',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_NTS_MAPS_LAND_DIST_XREF
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_NTS_MAPS_LAND_DIST_XREF',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_nts_maps_land_dist_xref',
    @source_query_template = 'SELECT LAND_DISTRICT_CHR, MAP_TILE
FROM MTA.MTA_NTS_MAPS_LAND_DIST_XREF',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_NTS_MAPS_MINING_DIV_XREF
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_NTS_MAPS_MINING_DIV_XREF',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_nts_maps_mining_div_xref',
    @source_query_template = 'SELECT MTA_MINING_DIVISION_CODE, MAP_TILE, ACTIVE_STATUS
FROM MTA.MTA_NTS_MAPS_MINING_DIV_XREF',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_OFFICER_CODE
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_OFFICER_CODE',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_officer_code',
    @source_query_template = 'SELECT MTA_OFFICER_CODE, MTA_OFFICE_CODE, DESCRIPTION, EFFECTIVE_DATE, EXPIRY_DATE, ACTIVE_STATUS
FROM MTA.MTA_OFFICER_CODE',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_OFFICE_CODE
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_OFFICE_CODE',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_office_code',
    @source_query_template = 'SELECT MTA_OFFICE_CODE, DESCRIPTION, EFFECTIVE_DATE, EXPIRY_DATE, ACTIVE_STATUS
FROM MTA.MTA_OFFICE_CODE',
    @watermark_column = '',
    @primary_key = 'MTA_OFFICE_CODE',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_ONE_POST_CLAIM
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_ONE_POST_CLAIM',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_one_post_claim',
    @source_query_template = 'SELECT TENURE_NUMBER_ID, MTA_DISTANCE_TYPE_CODE, MTA_ACQUIRED_TYPE_CODE, COMMENCED_DATE, COMPLETED_DATE,
       CLAIMED_UNITS_EAST, CLAIMED_UNITS_NORTH, DIRECTION_TO_LCP_FROM_OP, DIRECTION_TO_LCP_FROM_WP,
       DISTANCE_TO_LCP_FROM_OP, DISTANCE_TO_LCP_FROM_WP
FROM MTA.MTA_ONE_POST_CLAIM',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_ORGANIZATION
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_ORGANIZATION',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_organization',
    @source_query_template = 'SELECT ORGANIZATION_ID, MTA_MO_TYPE, ORGANIZATION_NAME, ORGANIZATION_ID_CONTAINS, ORGANIZATION_TYPE_CD,
       MINISTRY_CD, EXPIRY_DATE, ORGANIZATION_UNIT_CD, EFFECTIVE_DATE, ALIAS_NAME
FROM MTA.MTA_ORGANIZATION',
    @watermark_column = '',
    @primary_key = 'ORGANIZATION_ID',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_ORGANIZATION_TYPE
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_ORGANIZATION_TYPE',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_organization_type',
    @source_query_template = 'SELECT ORGANIZATION_TYPE_CD, DESCRIPTION, EFFECTIVE_DATE, EXPIRY_DATE
FROM MTA.MTA_ORGANIZATION_TYPE',
    @watermark_column = '',
    @primary_key = 'ORGANIZATION_TYPE_CD',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_OVERLAP_EVENT_TENURE_DOC
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_OVERLAP_EVENT_TENURE_DOC',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_overlap_event_tenure_doc',
    @source_query_template = 'SELECT EVENT_NUMBER_ID, TENURE_NUMBER_ID, REPORT_FILE, FILE_NAME
FROM MTA.MTA_OVERLAP_EVENT_TENURE_DOC',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_OVERLAP_REPORT_GEOPROC_LOG
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_OVERLAP_REPORT_GEOPROC_LOG',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_overlap_report_geoproc_log',
    @source_query_template = 'SELECT EVENT_NUMBER_ID, MTA_GEOPROCESSING_STATUS_CODE, MTA_GEOPROCESSING_TYPE_CODE, SCHEDULE_DATE,
       PERSON_ORGANIZATION_ID, COMMENTS, PROCESSED_DATE, FAILURE_COUNT, REPORT_FILE
FROM MTA.MTA_OVERLAP_REPORT_GEOPROC_LOG',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_OWNERSHIP_TRANSFER_EVENT
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_OWNERSHIP_TRANSFER_EVENT',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_ownership_transfer_event',
    @source_query_template = 'SELECT EVENT_NUMBER_ID, CLIENT_NUMBER_ID, CLIENT_NUMBER_ID_BUYER, MTA_DOCUMENT_TYPE_CODE
FROM MTA.MTA_OWNERSHIP_TRANSFER_EVENT',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_PAYMENT
-- The transaction and processing dates are lifecycle milestones. The inventory does not show a
-- timestamp that tracks all payment status changes.
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_PAYMENT',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_payment',
    @source_query_template = 'SELECT INVOICE_NUMBER, MTA_PAYMENT_METHOD_CODE, MTA_PAYMENT_STATUS_CODE, AMOUNT, START_TRANSACTION_DATE,
       END_TRANSACTION_DATE, PROCESS_DATE, PAYMENT_RECONCILIATION_STATUS
FROM MTA.MTA_PAYMENT',
    @watermark_column = '',
    @primary_key = 'INVOICE_NUMBER',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_PAYMENT_BCEP_LOG
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_PAYMENT_BCEP_LOG',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_payment_bcep_log',
    @source_query_template = 'SELECT INVOICE_NUMBER, APP_SESSION_ID, END_USER_ID, TRANSACTION_ID, TERMINAL_ID, ECHO_DATA, TOTAL_PST,
       TOTAL_GST, BANK_SESSION_KEY, BANK_AUTHORIZATION_CODE, BANK_DISPLAY_MESSAGE,
       ISO_RESPONSE_CODE, RECEIPT_REFERENCE_NUMBER, BANK_RESPONSE_CODE, BANK_PROCESS_DATE,
       MTA_CARD_TYPE_CODE, MTA_RESPONSE_STATUS_CODE_SSP, MTA_RESPONSE_STATUS_CODE_SPBR,
       MTA_WEB_SERVICE_RESPONSE_CODE
FROM MTA.MTA_PAYMENT_BCEP_LOG',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_PAYMENT_BCONLINE_LOG
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_PAYMENT_BCONLINE_LOG',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_payment_bconline_log',
    @source_query_template = 'SELECT INVOICE_NUMBER, VERSION, FEE_CODE, USERID, ACCOUNT_NAME, KEY, FAULT_CODE, FAULT_STRING, FOLIO,
       FORM_NUMBER, REMARKS, RESPONSE_TYPE, RETURN_CODE, RETURN_MESSAGE, STATUTORY_FEE, GST_AMOUNT,
       PST_AMOUNT, SERVICE_FEE
FROM MTA.MTA_PAYMENT_BCONLINE_LOG',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_PAYMENT_BEANSTREAM_LOG
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_PAYMENT_BEANSTREAM_LOG',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_payment_beanstream_log',
    @source_query_template = 'SELECT INVOICE_NUMBER, END_USER_ID, APP_SESSION_ID, TRANSACTION_ORDER_NUMBER, PAY_SESSION_ID,
       BANK_SESSION_KEY, TRANSACTION_AMOUNT, TOTAL_GST, TOTAL_PST, PROVIDER_TRANSACTION_ID,
       BANK_AUTHORIZATION_CODE, BANK_DISPLAY_MESSAGE, BANK_RESPONSE_CODE, PAYMENT_REQUEST_DATE,
       BANK_PROCESS_DATE, MTA_CARD_TYPE_CODE, MTA_TRANSACT_RQST_STATUS_CODE, SINGLE_PYM_RQST_STRING
FROM MTA.MTA_PAYMENT_BEANSTREAM_LOG',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_PAYMENT_DETAILS
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_PAYMENT_DETAILS',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_payment_details',
    @source_query_template = 'SELECT INVOICE_NUMBER, EVENT_NUMBER_ID, FEE_ID, QUANTITY, SUB_AMOUNT
FROM MTA.MTA_PAYMENT_DETAILS',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_PAYMENT_EIGEN_LOG
-- Confirm the receipt timestamp is populated on insert, rows are append-only, and delayed receipts
-- cannot fall below the saved watermark.
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_PAYMENT_EIGEN_LOG',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_payment_eigen_log',
    @source_query_template = 'SELECT INVOICE_NUMBER, SESSION_KEY, TRANSACTION_CODE, RESPONSE_CODE, REFERENCE_MESSAGE, CARD_TYPE,
       APPROVAL_CODE, SEQUENCE_NUMBER, ISO_RESPONSE_CODE, RECEIPT_TIMESTAMP
FROM MTA.MTA_PAYMENT_EIGEN_LOG',
    @watermark_column = '',
    @watermark_column = 'RECEIPT_TIMESTAMP',
    @primary_key = '',
    @load_type = 'FULL',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_PAYMENT_EVENT_FEE
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_PAYMENT_EVENT_FEE',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_payment_event_fee',
    @source_query_template = 'SELECT FEE_ID, MTA_EVENT_TYPE_CODE, MTA_PAYMENT_UNIT_CODE, UNIT_PRICE, MTA_PAYMENT_RMS_CODE,
       MTA_PAYMENT_RMSI_CODE, MTA_TENURE_SUB_TYPE_CODE, MTA_TENURE_TYPE_CODE, EFFECTIVE_DATE,
       EXPIRY_DATE
FROM MTA.MTA_PAYMENT_EVENT_FEE',
    @watermark_column = '',
    @primary_key = 'FEE_ID',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_PAYMENT_FRONTCOUNTER_LOG
-- Confirm UPDATE_DATE is populated for every insert and advanced on each status change, retry, or
-- other update.
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_PAYMENT_FRONTCOUNTER_LOG',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_payment_frontcounter_log',
    @source_query_template = 'SELECT INVOICE_NUMBER, TRACKING_NUMBER_ID, USER_NAME, TRANSACTION_NUMBER, TRANSACTION_STATUS, UPDATE_DATE,
       SYSTEM_MESSAGE, FAILURE_COUNT
FROM MTA.MTA_PAYMENT_FRONTCOUNTER_LOG',
    @watermark_column = 'UPDATE_DATE',
    @primary_key = '',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_PAYMENT_GARMS_LOG
-- Confirm UPDATE_DATE is populated on insert and advanced on each update.
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_PAYMENT_GARMS_LOG',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_payment_garms_log',
    @source_query_template = 'SELECT INVOICE_NUMBER, GARMS_ID, MTA_GARMS_ERROR_CODE, USER_NAME, AGENT_NUMBER, TRANSACTION_NUMBER,
       TRANSACTION_STATUS, UPDATE_DATE, UPDATE_NAME, SYSTEM_MESSAGE
FROM MTA.MTA_PAYMENT_GARMS_LOG',
    @watermark_column = 'UPDATE_DATE',
    @primary_key = '',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_PAYMENT_METHOD_CODE
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_PAYMENT_METHOD_CODE',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_payment_method_code',
    @source_query_template = 'SELECT MTA_PAYMENT_METHOD_CODE, DESCRIPTION, EFFECTIVE_DATE, EXPIRY_DATE
FROM MTA.MTA_PAYMENT_METHOD_CODE',
    @watermark_column = '',
    @primary_key = 'MTA_PAYMENT_METHOD_CODE',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_PAYMENT_RMS_CODE
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_PAYMENT_RMS_CODE',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_payment_rms_code',
    @source_query_template = 'SELECT MTA_PAYMENT_RMS_CODE, DESCRIPTION, EFFECTIVE_DATE, EXPIRY_DATE
FROM MTA.MTA_PAYMENT_RMS_CODE',
    @watermark_column = '',
    @primary_key = 'MTA_PAYMENT_RMS_CODE',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_PAYMENT_STATUS_CODE
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_PAYMENT_STATUS_CODE',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_payment_status_code',
    @source_query_template = 'SELECT MTA_PAYMENT_STATUS_CODE, DESCRIPTION, EFFECTIVE_DATE, EXPIRY_DATE
FROM MTA.MTA_PAYMENT_STATUS_CODE',
    @watermark_column = '',
    @primary_key = 'MTA_PAYMENT_STATUS_CODE',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_PAYMENT_UNIT_CODE
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_PAYMENT_UNIT_CODE',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_payment_unit_code',
    @source_query_template = 'SELECT MTA_PAYMENT_UNIT_CODE, DESCRIPTION, EFFECTIVE_DATE, EXPIRY_DATE
FROM MTA.MTA_PAYMENT_UNIT_CODE',
    @watermark_column = '',
    @primary_key = 'MTA_PAYMENT_UNIT_CODE',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_PERSON
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_PERSON',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_person',
    @source_query_template = 'SELECT PERSON_ID, MTA_PERSON_TYPE, LAST_NAME, MTA_OFFICER_CODE, MIDDLE_NAME, FIRST_NAME
FROM MTA.MTA_PERSON',
    @watermark_column = '',
    @primary_key = 'PERSON_ID',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_PERSON_ORGANIZATION
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_PERSON_ORGANIZATION',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_person_organization',
    @source_query_template = 'SELECT PERSON_ORGANIZATION_ID, PHONE_NUMBER, ORGANIZATION_ID, PERSON_ID, FAX_NUMBER, CELL_PHONE_NUMBER,
       EMAIL_ADDRESS, PUBLIC_PHONE_NUMBER, PUBLIC_FAX_NUMBER, PUBLIC_EMAIL_ADDRESS, WEBSITE_URL,
       EFFECTIVE_DATE, EXPIRY_DATE, POPULATED_NAME, NEW_ADDRESS_REQUIRED_IND,
       BUSINESS_REGISTRATION_NUMBER
FROM MTA.MTA_PERSON_ORGANIZATION',
    @watermark_column = '',
    @primary_key = 'PERSON_ORGANIZATION_ID',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_PERSON_ORG_ADDRESSES
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_PERSON_ORG_ADDRESSES',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_person_org_addresses',
    @source_query_template = 'SELECT PERSON_ORGANIZATION_ID, ADDRESS_ID, ADDRESS_TYPE_CD, MAIN_ADDRESS_IND
FROM MTA.MTA_PERSON_ORG_ADDRESSES',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_PLACER_LEASE
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_PLACER_LEASE',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_placer_lease',
    @source_query_template = 'SELECT TENURE_NUMBER_ID, TERM_YEARS, TERMS_CONDITIONS_IND, TERM_EXPIRY_DATE
FROM MTA.MTA_PLACER_LEASE',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_PLACER_LEASE_1988
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_PLACER_LEASE_1988',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_placer_lease_1988',
    @source_query_template = 'SELECT TENURE_NUMBER_ID, COMMENCED_DATE, COMPLETED_DATE, BEARING_TO_FP_FROM_IP,
       DISTANCE_LEFT_OF_LOCATION_LINE, DISTANCE_TO_FP_FROM_IP, THREE_POST_IND,
       MTA_DISTANCE_TYPE_CODE, BEARING_TO_FP_FROM_FWP, BEARING_TO_FP_FROM_MP,
       BEARING_TO_IP_FROM_IWP, BEARING_TO_MP_FROM_IP, BEARING_TO_MP_FROM_MWP,
       DISTANCE_RIGHT_OF_LOCATION_LIN, DISTANCE_TO_FP_FROM_FWP, DISTANCE_TO_FP_FROM_MP,
       DISTANCE_TO_IP_FROM_IWP, DISTANCE_TO_MP_FROM_IP, DISTANCE_TO_MP_FROM_MWP,
       TERMS_CONDITIONS_IND, TERM_EXPIRY_DATE, TERM_YEARS
FROM MTA.MTA_PLACER_LEASE_1988',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_PLACER_TWO_POST_CLAIM
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_PLACER_TWO_POST_CLAIM',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_placer_two_post_claim',
    @source_query_template = 'SELECT TENURE_NUMBER_ID, MTA_DISTANCE_TYPE_CODE, COMMENCED_DATE, COMPLETED_DATE, BEARING_TO_FP_FROM_IP,
       DISTANCE_TO_FP_FROM_IP, THREE_POST_IND, BEARING_TO_FP_FROM_FWP, BEARING_TO_FP_FROM_MP,
       BEARING_TO_IP_FROM_IWP, BEARING_TO_MP_FROM_IP, BEARING_TO_MP_FROM_MWP,
       DISTANCE_LEFT_OF_LOCATION_LINE, DISTANCE_RIGHT_OF_LOCATION_LIN, DISTANCE_TO_FP_FROM_FWP,
       DISTANCE_TO_FP_FROM_MP, DISTANCE_TO_IP_FROM_IWP, DISTANCE_TO_MP_FROM_IP,
       DISTANCE_TO_MP_FROM_MWP
FROM MTA.MTA_PLACER_TWO_POST_CLAIM',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_POST
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_POST',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_post',
    @source_query_template = 'SELECT POST_ID, UTM_EASTING, UTM_NORTHING, UTM_ZONE
FROM MTA.MTA_POST',
    @watermark_column = '',
    @primary_key = 'POST_ID',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_POST_TENURE_XREF
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_POST_TENURE_XREF',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_post_tenure_xref',
    @source_query_template = 'SELECT POST_ID, TENURE_NUMBER_ID, MTA_POST_TYPE_CODE
FROM MTA.MTA_POST_TENURE_XREF',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_POST_TYPE_CODE
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_POST_TYPE_CODE',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_post_type_code',
    @source_query_template = 'SELECT MTA_POST_TYPE_CODE, DESCRIPTION, EFFECTIVE_DATE, EXPIRY_DATE, POST_ORDER, ACTIVE_STATUS, DATA_FIELDS
FROM MTA.MTA_POST_TYPE_CODE',
    @watermark_column = '',
    @primary_key = 'MTA_POST_TYPE_CODE',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_PROTECTION_EVENT
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_PROTECTION_EVENT',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_protection_event',
    @source_query_template = 'SELECT EVENT_NUMBER_ID, MTA_PROTECTION_TYPE_CODE, EXPIRY_DATE
FROM MTA.MTA_PROTECTION_EVENT',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_PROTECTION_RELEASE
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_PROTECTION_RELEASE',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_protection_release',
    @source_query_template = 'SELECT EVENT_NUMBER_ID, TENURE_NUMBER_ID, RELEASE_COMMENTS, RELEASE_DATE
FROM MTA.MTA_PROTECTION_RELEASE',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_PROTECTION_TYPE_CODE
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_PROTECTION_TYPE_CODE',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_protection_type_code',
    @source_query_template = 'SELECT MTA_PROTECTION_TYPE_CODE, DESCRIPTION, EFFECTIVE_DATE, EXPIRY_DATE, ACTIVE_STATUS
FROM MTA.MTA_PROTECTION_TYPE_CODE',
    @watermark_column = '',
    @primary_key = 'MTA_PROTECTION_TYPE_CODE',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_REDUCTION_EVENT
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_REDUCTION_EVENT',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_reduction_event',
    @source_query_template = 'SELECT EVENT_NUMBER_ID, NEW_AREA_IN_UNITS, OLD_AREA_IN_UNITS
FROM MTA.MTA_REDUCTION_EVENT',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_REDU_GRID_DELETED_XREF
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_REDU_GRID_DELETED_XREF',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_redu_grid_deleted_xref',
    @source_query_template = 'SELECT CELL_KEY_ID, EVENT_NUMBER_ID
FROM MTA.MTA_REDU_GRID_DELETED_XREF',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_REFUND_PAYMENT_EVENT
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_REFUND_PAYMENT_EVENT',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_refund_payment_event',
    @source_query_template = 'SELECT INVOICE_NUMBER, EVENT_NUMBER_ID, AMOUNT
FROM MTA.MTA_REFUND_PAYMENT_EVENT',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_REGION_CODE
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_REGION_CODE',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_region_code',
    @source_query_template = 'SELECT REGION_CODE, DESCRIPTION, EFFECTIVE_DATE, EXPIRY_DATE, HECTARES_PER_UNIT
FROM MTA.MTA_REGION_CODE',
    @watermark_column = '',
    @primary_key = 'REGION_CODE',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_RESERVATION_CODE
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_RESERVATION_CODE',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_reservation_code',
    @source_query_template = 'SELECT MTA_RESERVATION_CODE, DESCRIPTION, EFFECTIVE_DATE, EXPIRY_DATE, ACTIVE_STATUS
FROM MTA.MTA_RESERVATION_CODE',
    @watermark_column = '',
    @primary_key = 'MTA_RESERVATION_CODE',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_RESPONSE_STATUS_CODE
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_RESPONSE_STATUS_CODE',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_response_status_code',
    @source_query_template = 'SELECT MTA_RESPONSE_STATUS_CODE, DESCRIPTION, EFFECTIVE_DATE, EXPIRY_DATE
FROM MTA.MTA_RESPONSE_STATUS_CODE',
    @watermark_column = '',
    @primary_key = 'MTA_RESPONSE_STATUS_CODE',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_SECURITY_ACCESS_LOGIN
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_SECURITY_ACCESS_LOGIN',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_security_access_login',
    @source_query_template = 'SELECT GUID, PERSON_ORGANIZATION_ID, USER_NAME, PASSWORD, DOMAIN
FROM MTA.MTA_SECURITY_ACCESS_LOGIN',
    @watermark_column = '',
    @primary_key = 'GUID',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_SECURITY_DAO_PROXY
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_SECURITY_DAO_PROXY',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_security_dao_proxy',
    @source_query_template = 'SELECT DAO_ID, DAO_NAME, DAO_ALIAS
FROM MTA.MTA_SECURITY_DAO_PROXY',
    @watermark_column = '',
    @primary_key = 'DAO_ID',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_SECURITY_GROUP
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_SECURITY_GROUP',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_security_group',
    @source_query_template = 'SELECT GROUP_ID, ROLE_ID, GROUP_NAME, DESCRIPTION, EXPIRY_DATE
FROM MTA.MTA_SECURITY_GROUP',
    @watermark_column = '',
    @primary_key = 'GROUP_ID',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_SECURITY_ROLE
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_SECURITY_ROLE',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_security_role',
    @source_query_template = 'SELECT ROLE_ID, ROLE_NAME, DESCRIPTION
FROM MTA.MTA_SECURITY_ROLE',
    @watermark_column = '',
    @primary_key = 'ROLE_ID',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_SEC_ACCESS_CTRL_ACTION
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_SEC_ACCESS_CTRL_ACTION',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_sec_access_ctrl_action',
    @source_query_template = 'SELECT ACTION_ID, ACTION_NAME, DESCRIPTION
FROM MTA.MTA_SEC_ACCESS_CTRL_ACTION',
    @watermark_column = '',
    @primary_key = 'ACTION_ID',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_SEC_LOGIN_GROUP_XREF
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_SEC_LOGIN_GROUP_XREF',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_sec_login_group_xref',
    @source_query_template = 'SELECT GUID, GROUP_ID
FROM MTA.MTA_SEC_LOGIN_GROUP_XREF',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_SEC_ROLE_ACTION_XREF
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_SEC_ROLE_ACTION_XREF',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_sec_role_action_xref',
    @source_query_template = 'SELECT ROLE_ID, ACTION_ID
FROM MTA.MTA_SEC_ROLE_ACTION_XREF',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_SEC_ROLE_DAO_PROXY_XREF
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_SEC_ROLE_DAO_PROXY_XREF',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_sec_role_dao_proxy_xref',
    @source_query_template = 'SELECT DAO_ID, ROLE_ID
FROM MTA.MTA_SEC_ROLE_DAO_PROXY_XREF',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_SENDER_TYPE_CODE
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_SENDER_TYPE_CODE',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_sender_type_code',
    @source_query_template = 'SELECT MTA_SENDER_TYPE_CODE, DESCRIPTION, EFFECTIVE_DATE, EXPIRY_DATE
FROM MTA.MTA_SENDER_TYPE_CODE',
    @watermark_column = '',
    @primary_key = 'MTA_SENDER_TYPE_CODE',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_SITE
-- Creation, review, and termination dates track separate milestones. The inventory does not show a
-- timestamp that tracks general site updates.
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_SITE',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_site',
    @source_query_template = 'SELECT SITE_NUMBER_ID, MTA_SITE_ORDER_RESTR_CODE, MTA_SITE_STATUS_CODE, SITE_NAME, MTA_SITE_REASON_CODE,
       MTA_TERMINATION_TYPE_CODE, PROJECT_ID, TOTAL_AREA, OLD_SITE_NUMBER, FILE_ID, REVIEW_DATE,
       SITE_COAL_IND, SITE_MINERAL_IND, SITE_PLACER_IND, CREATION_DATE, TERMINATION_DATE,
       TERMINATION_COMMENTS, OIC_NUMBER, SUNSET_DATE, CGC_NUMBER, BC_REG_NUMBER, MO_NUMBER,
       PERSON_ORGANIZATION_ID, EFFECTIVE_DATE, DEPOSITED_DATE
FROM MTA.MTA_SITE',
    @watermark_column = '',
    @primary_key = 'SITE_NUMBER_ID',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_SITE_CHANGE_STEP_EVENT
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_SITE_CHANGE_STEP_EVENT',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_site_change_step_event',
    @source_query_template = 'SELECT EVENT_NUMBER_ID, MTA_SITE_STEP_TYPE_CODE, STEP_START_DATE, ENTRY_TIMESTAMP, BC_REG_NUMBER,
       MO_NUMBER, OIC_NUMBER, CGC_NUMBER, PUBLIC_ACCESS_IND, PUBLIC_ACCESS_TIMESTAMP
FROM MTA.MTA_SITE_CHANGE_STEP_EVENT',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_SITE_CONDITION
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_SITE_CONDITION',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_site_condition',
    @source_query_template = 'SELECT SITE_NUMBER_ID, COMMENTS, MTA_SITE_CONDITION_CODE
FROM MTA.MTA_SITE_CONDITION',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_SITE_CONDITION_CODE
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_SITE_CONDITION_CODE',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_site_condition_code',
    @source_query_template = 'SELECT MTA_SITE_CONDITION_CODE, DESCRIPTION, EFFECTIVE_DATE, EXPIRY_DATE, ACTIVE_STATUS
FROM MTA.MTA_SITE_CONDITION_CODE',
    @watermark_column = '',
    @primary_key = 'MTA_SITE_CONDITION_CODE',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_SITE_EVENT
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_SITE_EVENT',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_site_event',
    @source_query_template = 'SELECT EVENT_NUMBER_ID, BC_REG_NUMBER, DUE_DATE, MO_NUMBER, NEW_SUNSET_DATE, OIC_NUMBER, CGC_NUMBER
FROM MTA.MTA_SITE_EVENT',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_SITE_EVENT_HIST_STEPS
-- Confirm each history step is appended with an entry timestamp, including public-access changes,
-- or that every in-place update advances this timestamp.
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_SITE_EVENT_HIST_STEPS',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_site_event_hist_steps',
    @source_query_template = 'SELECT SITE_EVENT_HIST_STEP_ID, EVENT_NUMBER_ID_PERTAINS_TO, MTA_SITE_STEP_TYPE_CODE, STEP_START_DATE,
       ENTRY_TIMESTAMP, EVENT_NUMBER_ID, PUBLIC_ACCESS_IND, PUBLIC_ACCESS_TIMESTAMP
FROM MTA.MTA_SITE_EVENT_HIST_STEPS',
    @watermark_column = '',
    @watermark_column = 'ENTRY_TIMESTAMP',
    @primary_key = 'SITE_EVENT_HIST_STEP_ID',
    @load_type = 'FULL',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_SITE_EVENT_XREF
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_SITE_EVENT_XREF',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_site_event_xref',
    @source_query_template = 'SELECT SITE_NUMBER_ID, EVENT_NUMBER_ID
FROM MTA.MTA_SITE_EVENT_XREF',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_SITE_ORDER_RESTR_CODE
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_SITE_ORDER_RESTR_CODE',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_site_order_restr_code',
    @source_query_template = 'SELECT MTA_SITE_ORDER_RESTR_CODE, DESCRIPTION, EFFECTIVE_DATE, EXPIRY_DATE, ACTIVE_STATUS
FROM MTA.MTA_SITE_ORDER_RESTR_CODE',
    @watermark_column = '',
    @primary_key = 'MTA_SITE_ORDER_RESTR_CODE',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_SITE_PROJECT
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_SITE_PROJECT',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_site_project',
    @source_query_template = 'SELECT PROJECT_ID, PROJECT_NAME
FROM MTA.MTA_SITE_PROJECT',
    @watermark_column = '',
    @primary_key = 'PROJECT_ID',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_SITE_REASON_CODE
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_SITE_REASON_CODE',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_site_reason_code',
    @source_query_template = 'SELECT MTA_SITE_REASON_CODE, DESCRIPTION, EFFECTIVE_DATE, EXPIRY_DATE, ACTIVE_STATUS
FROM MTA.MTA_SITE_REASON_CODE',
    @watermark_column = '',
    @primary_key = 'MTA_SITE_REASON_CODE',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_SITE_STATUS_CODE
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_SITE_STATUS_CODE',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_site_status_code',
    @source_query_template = 'SELECT MTA_SITE_STATUS_CODE, DESCRIPTION, EFFECTIVE_DATE, EXPIRY_DATE
FROM MTA.MTA_SITE_STATUS_CODE',
    @watermark_column = '',
    @primary_key = 'MTA_SITE_STATUS_CODE',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_SITE_STEP_TYPE_CODE
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_SITE_STEP_TYPE_CODE',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_site_step_type_code',
    @source_query_template = 'SELECT MTA_SITE_STEP_TYPE_CODE, DESCRIPTION, EFFECTIVE_DATE, EXPIRY_DATE, DETAILS_IND, STEP_RANK,
       ACTIVE_STATUS
FROM MTA.MTA_SITE_STEP_TYPE_CODE',
    @watermark_column = '',
    @primary_key = 'MTA_SITE_STEP_TYPE_CODE',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_SKETCH_LOG
-- Confirm each log entry has a non-null log date and existing entries are immutable.
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_SKETCH_LOG',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_sketch_log',
    @source_query_template = 'SELECT TENURE_NUMBER_ID, EVENT_NUMBER_ID, LOG_DATE, MTA_OFFICER_CODE
FROM MTA.MTA_SKETCH_LOG',
    @watermark_column = '',
    @watermark_column = 'LOG_DATE',
    @primary_key = '',
    @load_type = 'FULL',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_SOW_EVENT
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_SOW_EVENT',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_sow_event',
    @source_query_template = 'SELECT EVENT_NUMBER_ID, MTA_WORK_TYPE_CODE, AMOUNT, WORK_START_DATE, WORK_STOP_DATE, MINE_PERMIT_NUMBER,
       PAC_NAME, PAC_DEBIT
FROM MTA.MTA_SOW_EVENT',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_SOW_EVENT_REPORT_XREF
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_SOW_EVENT_REPORT_XREF',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_sow_event_report_xref',
    @source_query_template = 'SELECT REPORT_ID, EVENT_NUMBER_ID
FROM MTA.MTA_SOW_EVENT_REPORT_XREF',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_SOW_LOTS
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_SOW_LOTS',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_sow_lots',
    @source_query_template = 'SELECT EVENT_NUMBER_ID, LOT_NUMBER
FROM MTA.MTA_SOW_LOTS',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_SOW_REPORT
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_SOW_REPORT',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_sow_report',
    @source_query_template = 'SELECT REPORT_ID, APPROVED_IND, AMENDED_IND
FROM MTA.MTA_SOW_REPORT',
    @watermark_column = '',
    @primary_key = 'REPORT_ID',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_SOW_REPORT_DOC_XREF
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_SOW_REPORT_DOC_XREF',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_sow_report_doc_xref',
    @source_query_template = 'SELECT REPORT_ID, DOC_ATTACHMENT_ID, PREVIOUS_DOC_ATTACHMENT_ID
FROM MTA.MTA_SOW_REPORT_DOC_XREF',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_SOW_WORK_TYPE_XREF
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_SOW_WORK_TYPE_XREF',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_sow_work_type_xref',
    @source_query_template = 'SELECT EVENT_NUMBER_ID, MTA_WORK_TYPE_ITEM_CODE
FROM MTA.MTA_SOW_WORK_TYPE_XREF',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_SUBDIVISION_EVENT
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_SUBDIVISION_EVENT',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_subdivision_event',
    @source_query_template = 'SELECT EVENT_NUMBER_ID, TENURE_NUMBER_ID, AREA, ORDER_ID, GOOD_TO_DATE, CLAIM_NAME
FROM MTA.MTA_SUBDIVISION_EVENT',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_SUBD_TENURE_CELL_XREF
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_SUBD_TENURE_CELL_XREF',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_subd_tenure_cell_xref',
    @source_query_template = 'SELECT EVENT_NUMBER_ID, TENURE_NUMBER_ID, CELL_KEY_ID
FROM MTA.MTA_SUBD_TENURE_CELL_XREF',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_SURVEY_EVENT
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_SURVEY_EVENT',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_survey_event',
    @source_query_template = 'SELECT EVENT_NUMBER_ID, MTA_SURVEY_TYPE_CODE
FROM MTA.MTA_SURVEY_EVENT',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_SURVEY_TYPE_CODE
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_SURVEY_TYPE_CODE',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_survey_type_code',
    @source_query_template = 'SELECT MTA_SURVEY_TYPE_CODE, DESCRIPTION, EFFECTIVE_DATE, EXPIRY_DATE, ACTIVE_STATUS
FROM MTA.MTA_SURVEY_TYPE_CODE',
    @watermark_column = '',
    @primary_key = 'MTA_SURVEY_TYPE_CODE',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_TENURE
-- ISSUE_DATE and GOOD_TO_DATE are business dates. A separate last-modified column would be needed
-- to capture general tenure updates incrementally.
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_TENURE',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_tenure',
    @source_query_template = 'SELECT TENURE_NUMBER_ID, MTA_TENURE_SUB_TYPE_CODE, MTA_TITLE_TYPE_CODE, MTA_TENURE_TYPE_CODE, ISSUE_DATE,
       GOOD_TO_DATE, MTA_TERMINATION_TYPE_CODE, MTA_MINING_DIVISION_CODE,
       TENURE_NUMBER_ID_DEMISED_TO, TENURE_NUMBER_ID_GROUPED_BY, CLAIM_NAME, TAG_NUMBER,
       AREA_IN_HECTARES, OLD_TENURE_CODE, TERMINATION_DATE, TERMINATION_COMMENTS, PENDING_COMMENTS,
       FEATURE_TYPE, PROTECTED_IND, WORK_REQUIRED_ISSUE_DATE, TERMS_AND_CONDITIONS
FROM MTA.MTA_TENURE',
    @watermark_column = '',
    @primary_key = 'TENURE_NUMBER_ID',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_TENURE_BCGS_MAPS_XREF
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_TENURE_BCGS_MAPS_XREF',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_tenure_bcgs_maps_xref',
    @source_query_template = 'SELECT TENURE_NUMBER_ID, MAP_TILE, SEQ_NUM
FROM MTA.MTA_TENURE_BCGS_MAPS_XREF',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_TENURE_CIL_XREF
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_TENURE_CIL_XREF',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_tenure_cil_xref',
    @source_query_template = 'SELECT TENURE_NUMBER_ID, EVENT_NUMBER_ID, AMOUNT, NEW_GOOD_TO_DATE, OLD_GOOD_TO_DATE, SUBMISSION_FEE
FROM MTA.MTA_TENURE_CIL_XREF',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_TENURE_COAL_GRID_XREF
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_TENURE_COAL_GRID_XREF',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_tenure_coal_grid_xref',
    @source_query_template = 'SELECT TENURE_NUMBER_ID, CELL_KEY_ID
FROM MTA.MTA_TENURE_COAL_GRID_XREF',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_TENURE_DELETE_LOG
-- Use the entry date to load new deletion records if this log is append-only. Loading the log does
-- not itself remove rows from MTA_TENURE.
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_TENURE_DELETE_LOG',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_tenure_delete_log',
    @source_query_template = 'SELECT TENURE_NUMBER_ID, MTA_TITLE_TYPE_CODE, COMMENTS, DATA_ENTRY_DATE, TENURE_NAME
FROM MTA.MTA_TENURE_DELETE_LOG',
    @watermark_column = '',
    @watermark_column = 'DATA_ENTRY_DATE',
    @primary_key = '',
    @load_type = 'FULL',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_TENURE_EVENT_XREF
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_TENURE_EVENT_XREF',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_tenure_event_xref',
    @source_query_template = 'SELECT TENURE_NUMBER_ID, EVENT_NUMBER_ID
FROM MTA.MTA_TENURE_EVENT_XREF',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_TENURE_GRID_XREF
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_TENURE_GRID_XREF',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_tenure_grid_xref',
    @source_query_template = 'SELECT CELL_KEY_ID, TENURE_NUMBER_ID, MTA_CELL_SPAN_CODE
FROM MTA.MTA_TENURE_GRID_XREF',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_TENURE_NTS_MAPS_XREF
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_TENURE_NTS_MAPS_XREF',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_tenure_nts_maps_xref',
    @source_query_template = 'SELECT MAP_TILE, TENURE_NUMBER_ID, SEQ_NUM, QUADRANT
FROM MTA.MTA_TENURE_NTS_MAPS_XREF',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_TENURE_SOW_XREF
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_TENURE_SOW_XREF',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_tenure_sow_xref',
    @source_query_template = 'SELECT EVENT_NUMBER_ID, TENURE_NUMBER_ID, WORK_PERFORMED_IND, NEW_GOOD_TO_DATE, OLD_GOOD_TO_DATE,
       TENURE_AREA, REQUIRED_WORK_AMOUNT, SUBMISSION_FEE
FROM MTA.MTA_TENURE_SOW_XREF',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_TENURE_SUB_TYPE_CODE
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_TENURE_SUB_TYPE_CODE',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_tenure_sub_type_code',
    @source_query_template = 'SELECT MTA_TENURE_SUB_TYPE_CODE, DESCRIPTION, EFFECTIVE_DATE, EXPIRY_DATE, ACTIVE_STATUS
FROM MTA.MTA_TENURE_SUB_TYPE_CODE',
    @watermark_column = '',
    @primary_key = 'MTA_TENURE_SUB_TYPE_CODE',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_TENURE_TRANSFER_DETAILS
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_TENURE_TRANSFER_DETAILS',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_tenure_transfer_details',
    @source_query_template = 'SELECT EVENT_NUMBER_ID, TENURE_NUMBER_ID, TRANSFER_TENURE_PERCENTAGE
FROM MTA.MTA_TENURE_TRANSFER_DETAILS',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_TENURE_TYPE_CODE
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_TENURE_TYPE_CODE',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_tenure_type_code',
    @source_query_template = 'SELECT MTA_TENURE_TYPE_CODE, DESCRIPTION, EFFECTIVE_DATE, EXPIRY_DATE, ACTIVE_STATUS
FROM MTA.MTA_TENURE_TYPE_CODE',
    @watermark_column = '',
    @primary_key = 'MTA_TENURE_TYPE_CODE',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_TERMINATION_TYPE_CODE
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_TERMINATION_TYPE_CODE',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_termination_type_code',
    @source_query_template = 'SELECT MTA_TERMINATION_TYPE_CODE, DESCRIPTION, EFFECTIVE_DATE, EXPIRY_DATE
FROM MTA.MTA_TERMINATION_TYPE_CODE',
    @watermark_column = '',
    @primary_key = 'MTA_TERMINATION_TYPE_CODE',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_TITLE_FILTER_CODE
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_TITLE_FILTER_CODE',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_title_filter_code',
    @source_query_template = 'SELECT MTA_TITLE_FILTER_CODE, MTA_TITLE_TYPE_CODE, DESCRIPTION, EFFECTIVE_DATE, EXPIRY_DATE, ACTIVE_STATUS
FROM MTA.MTA_TITLE_FILTER_CODE',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_TITLE_RULES
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_TITLE_RULES',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_title_rules',
    @source_query_template = 'SELECT TITLE_RULE_ID, MTA_TITLE_TYPE_CODE, MTA_TITLE_FILTER_CODE, POST_TYPES, MAX_WIDTH, MAX_AREA
FROM MTA.MTA_TITLE_RULES',
    @watermark_column = '',
    @primary_key = 'TITLE_RULE_ID',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_TITLE_TYPE_CODE
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_TITLE_TYPE_CODE',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_title_type_code',
    @source_query_template = 'SELECT MTA_TITLE_TYPE_CODE, DESCRIPTION, EFFECTIVE_DATE, EXPIRY_DATE, ACTIVE_STATUS
FROM MTA.MTA_TITLE_TYPE_CODE',
    @watermark_column = '',
    @primary_key = 'MTA_TITLE_TYPE_CODE',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_TRANSACT_RQST_STATUS_CODE
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_TRANSACT_RQST_STATUS_CODE',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_transact_rqst_status_code',
    @source_query_template = 'SELECT MTA_TRANSACT_RQST_STATUS_CODE, DESCRIPTION, EFFECTIVE_DATE, EXPIRY_DATE
FROM MTA.MTA_TRANSACT_RQST_STATUS_CODE',
    @watermark_column = '',
    @primary_key = 'MTA_TRANSACT_RQST_STATUS_CODE',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_TWO_POST_CLAIM
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_TWO_POST_CLAIM',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_two_post_claim',
    @source_query_template = 'SELECT TENURE_NUMBER_ID, MTA_DISTANCE_TYPE_CODE, BEARING_TO_FP_FROM_IP, BID_IND, COMMENCED_DATE,
       COMPLETED_DATE, DISTANCE_TO_FP_FROM_IP, BEARING_TO_FP_FROM_FWP, BEARING_TO_IP_FROM_IWP,
       DISTANCE_LEFT_OF_LOCATION_LINE, DISTANCE_RIGHT_OF_LOCATION_LIN, DISTANCE_TO_FP_FROM_FWP,
       DISTANCE_TO_IP_FROM_IWP
FROM MTA.MTA_TWO_POST_CLAIM',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_USER_ACQUISITION_ATTEMPT
-- Confirm attempt records are append-only and the timestamp is assigned when each attempt is
-- recorded.
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_USER_ACQUISITION_ATTEMPT',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_user_acquisition_attempt',
    @source_query_template = 'SELECT USER_ACQUISITION_ATTEMPT_ID, PERSON_ORGANIZATION_ID, USER_ID, RECORDING_DATE_ATTEMPT
FROM MTA.MTA_USER_ACQUISITION_ATTEMPT',
    @watermark_column = '',
    @watermark_column = 'RECORDING_DATE_ATTEMPT',
    @primary_key = 'USER_ACQUISITION_ATTEMPT_ID',
    @load_type = 'FULL',
    @load_type = 'INCREMENTAL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_USER_ACTIVATION_EVENT
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_USER_ACTIVATION_EVENT',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_user_activation_event',
    @source_query_template = 'SELECT EVENT_NUMBER_ID, GROUP_ID, PERSON_ORGANIZATION_ID, ACTIVATION_TYPE, USER_ID, GUID
FROM MTA.MTA_USER_ACTIVATION_EVENT',
    @watermark_column = '',
    @primary_key = '',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_WEB_SERVICE_RESPONSE_CODE
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_WEB_SERVICE_RESPONSE_CODE',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_web_service_response_code',
    @source_query_template = 'SELECT MTA_WEB_SERVICE_RESPONSE_CODE, DESCRIPTION, EFFECTIVE_DATE, EXPIRY_DATE
FROM MTA.MTA_WEB_SERVICE_RESPONSE_CODE',
    @watermark_column = '',
    @primary_key = 'MTA_WEB_SERVICE_RESPONSE_CODE',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_WORK_TYPE_CODE
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_WORK_TYPE_CODE',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_work_type_code',
    @source_query_template = 'SELECT MTA_WORK_TYPE_CODE, DESCRIPTION, EFFECTIVE_DATE, EXPIRY_DATE, SOW_REPORT_IND, ACTIVE_STATUS,
       DISPLAY_ORDER
FROM MTA.MTA_WORK_TYPE_CODE',
    @watermark_column = '',
    @primary_key = 'MTA_WORK_TYPE_CODE',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO

-- MTA.MTA_WORK_TYPE_ITEM_CODE
EXEC [app].[usp_upsert_pipeline_control]
    @pipeline_name = 'pl_ingest_mto',
    @source_system = 'mta',
    @source_entity = 'MTA.MTA_WORK_TYPE_ITEM_CODE',
    @source_connection_string = NULL,
    @key_vault_url = 'https://mines-fabric-kv01.vault.azure.net',
    @target_schema = 'raw/parquet',
    @target_table = 'mta_work_type_item_code',
    @source_query_template = 'SELECT MTA_WORK_TYPE_ITEM_CODE, DESCRIPTION, EFFECTIVE_DATE, EXPIRY_DATE, MTA_WORK_TYPE_CODE
FROM MTA.MTA_WORK_TYPE_ITEM_CODE',
    @watermark_column = '',
    @primary_key = 'MTA_WORK_TYPE_ITEM_CODE',
    @load_type = 'FULL',
    @load_frequency = NULL,
    @priority = 100,
    @dependency_on = NULL;
GO
