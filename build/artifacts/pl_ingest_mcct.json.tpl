{
  "name": "pl_ingest_mcct",
  "properties": {
    "activities": [
      {
        "type": "Lookup",
        "typeProperties": {
          "source": {
            "type": "SqlServerSource",
            "sqlReaderQuery": {
              "type": "Expression",
              "value": "@concat('SELECT control_id, pipeline_name, source_system, source_entity, target_schema, target_table, source_query_template, watermark_column, last_watermark, load_type, priority, from_date, to_date FROM [app].[pipeline_control] WHERE [pipeline_name] = ''', pipeline().parameters.pipeline_name, ''' AND [is_active] = 1 ', if(empty(pipeline().parameters.table_filter_csv), '', concat('AND [target_table] IN (''', replace(pipeline().parameters.table_filter_csv, ',', ''','''), ''') ')), 'ORDER BY [priority] ASC')"
            },
            "partitionOption": "None",
            "queryTimeout": "02:00:00",
            "datasetSettings": {
              "type": "SqlServerTable",
              "typeProperties": {
                "schema": "app",
                "table": "pipeline_control",
                "database": "{{.warehouse_name}}"
              },
              "schema": [],
              "externalReferences": {
                "connection": "{{.warehouse_connection_id}}"
              },
              "annotations": []
            }
          },
          "datasetSettings": {
            "type": "SqlServerTable",
            "typeProperties": {
              "schema": "app",
              "table": "pipeline_control",
              "database": "{{.warehouse_name}}"
            },
            "schema": [],
            "externalReferences": {
              "connection": "{{.warehouse_connection_id}}"
            },
            "annotations": []
          },
          "firstRowOnly": false
        },
        "policy": {
          "timeout": "0.12:00:00",
          "retry": 0,
          "retryIntervalInSeconds": 30,
          "secureInput": false,
          "secureOutput": false
        },
        "name": "Lookup_ControlTable",
        "dependsOn": []
      },
      {
        "type": "ForEach",
        "typeProperties": {
          "isSequential": false,
          "batchCount": 10,
          "items": {
            "value": "@activity('Lookup_ControlTable').output.value",
            "type": "Expression"
          },
          "activities": [
            {
              "type": "Script",
              "typeProperties": {
                "database": "{{.warehouse_name}}",
                "scripts": [
                  {
                    "text": {
                      "type": "Expression",
                      "value": "@concat('EXEC [app].[usp_pipeline_log] @mode=''START'', @activity_run_id=''', concat(pipeline().RunId, '-', string(item().control_id)), ''', @run_id=''', pipeline().RunId, ''', @pipeline_name=''', pipeline().parameters.pipeline_name, ''', @source_entity=''', item().source_entity, ''', @target_schema=''', item().target_schema, ''', @target_table=''', item().target_table, ''', @from_date=''', if(not(empty(pipeline().parameters.override_from_date)), pipeline().parameters.override_from_date, if(empty(coalesce(item().last_watermark, '')), if(empty(string(item().from_date)), '1900-01-01 00:00:00', formatDateTime(item().from_date, 'yyyy-MM-dd HH:mm:ss')), item().last_watermark)), ''', @to_date=''', if(not(empty(pipeline().parameters.override_to_date)), pipeline().parameters.override_to_date, formatDateTime(utcNow(), 'yyyy-MM-dd HH:mm:ss')), ''', @watermark_start=', if(empty(coalesce(item().last_watermark, '')), 'NULL', concat('''', item().last_watermark, '''')), ', @environment=''', pipeline().parameters.environment, ''', @triggered_by=''', pipeline().parameters.triggered_by, '''')"
                    },
                    "type": "NonQuery"
                  }
                ],
                "scriptBlockExecutionTimeout": "02:00:00"
              },
              "externalReferences": {
                "connection": "{{.warehouse_connection_id}}"
              },
              "policy": {
                "timeout": "0.00:05:00",
                "retry": 5,
                "retryIntervalInSeconds": 30,
                "secureInput": false,
                "secureOutput": false
              },
              "name": "Log_Start",
              "dependsOn": []
            },
            {
              "type": "Copy",
              "typeProperties": {
                "source": {
                  "type": "CommonDataServiceForAppsSource",
                  "query": {
                    "type": "Expression",
                    "value": "@if(empty(coalesce(item().source_query_template, '')), concat('<fetch><entity name=\"', item().source_entity, '\"><all-attributes /></entity></fetch>'), replace(replace(item().source_query_template, '@from_date', if(not(empty(pipeline().parameters.override_from_date)), pipeline().parameters.override_from_date, if(empty(coalesce(item().last_watermark, '')), if(empty(string(item().from_date)), '1900-01-01 00:00:00', formatDateTime(item().from_date, 'yyyy-MM-dd HH:mm:ss')), item().last_watermark))), '@to_date', if(not(empty(pipeline().parameters.override_to_date)), pipeline().parameters.override_to_date, formatDateTime(utcNow(), 'yyyy-MM-dd HH:mm:ss'))))"
                  },
                  "datasetSettings": {
                    "type": "CommonDataServiceForAppsEntity",
                    "typeProperties": {
                      "entityName": {
                        "type": "Expression",
                        "value": "@item().source_entity"
                      }
                    },
                    "schema": [],
                    "externalReferences": {
                      "connection": "{{.mcct_connection_id}}"
                    },
                    "annotations": []
                  }
                },
                "sink": {
                  "type": "ParquetSink",
                  "formatSettings": {
                    "type": "ParquetWriteSettings",
                    "enableVertiParquet": true
                  },
                  "storeSettings": {
                    "type": "LakehouseWriteSettings",
                    "recursiveCompression": false
                  },
                  "datasetSettings": {
                    "type": "Parquet",
                    "typeProperties": {
                      "location": {
                        "type": "LakehouseLocation",
                        "folderPath": {
                          "type": "Expression",
                          "value": "@concat(item().target_schema, '/', item().target_table, '/', formatDateTime(utcNow(), 'yyyy'), '/', formatDateTime(utcNow(), 'MM'), '/', formatDateTime(utcNow(), 'dd'))"
                        },
                        "fileName": {
                          "type": "Expression",
                          "value": "@concat(item().target_table, '_', formatDateTime(utcNow(), 'yyyyMMdd_HHmmss'), '.parquet')"
                        }
                      },
                      "compressionCodec": "snappy"
                    },
                    "schema": [],
                    "linkedService": {
                      "name": "{{.lakehouse_name}}",
                      "properties": {
                        "type": "Lakehouse",
                        "typeProperties": {
                          "artifactId": "{{.lakehouse_id}}",
                          "workspaceId": "{{.workspace_id}}",
                          "rootFolder": "Files"
                        },
                        "annotations": []
                      }
                    },
                    "annotations": []
                  }
                },
                "enableStaging": false
              },
              "policy": {
                "timeout": "0.12:00:00",
                "retry": 0,
                "retryIntervalInSeconds": 30,
                "secureInput": false,
                "secureOutput": false
              },
              "name": "Copy_Full",
              "dependsOn": [
                {
                  "activity": "Log_Start",
                  "dependencyConditions": [
                    "Succeeded"
                  ]
                }
              ]
            },
            {
              "type": "Script",
              "typeProperties": {
                "database": "{{.warehouse_name}}",
                "scripts": [
                  {
                    "text": {
                      "type": "Expression",
                      "value": "@concat('EXEC [app].[usp_pipeline_log] @mode=''END'', @activity_run_id=''', concat(pipeline().RunId, '-', string(item().control_id)), ''', @control_id=', string(item().control_id), ', @status=''SUCCEEDED'', @rows_read=', string(coalesce(activity('Copy_Full').output?.rowsRead, 0)), ', @rows_written=', string(coalesce(activity('Copy_Full').output?.rowsCopied, 0)), ', @new_watermark=', if(greater(coalesce(activity('Copy_Full').output?.rowsCopied, 0), 0), concat('''', if(not(empty(pipeline().parameters.override_to_date)), pipeline().parameters.override_to_date, formatDateTime(utcNow(), 'yyyy-MM-dd HH:mm:ss')), ''''), 'NULL'), ', @window_from=''', if(not(empty(pipeline().parameters.override_from_date)), pipeline().parameters.override_from_date, if(empty(coalesce(item().last_watermark, '')), if(empty(string(item().from_date)), '1900-01-01 00:00:00', formatDateTime(item().from_date, 'yyyy-MM-dd HH:mm:ss')), item().last_watermark)), ''', @window_to=''', if(not(empty(pipeline().parameters.override_to_date)), pipeline().parameters.override_to_date, formatDateTime(utcNow(), 'yyyy-MM-dd HH:mm:ss')), ''', @advance=', if(or(not(or(not(empty(pipeline().parameters.override_from_date)), not(empty(pipeline().parameters.override_to_date)))), equals(toLower(pipeline().parameters.advance_watermark_on_override), 'true')), '1', '0'))"
                    },
                    "type": "NonQuery"
                  }
                ],
                "scriptBlockExecutionTimeout": "02:00:00"
              },
              "externalReferences": {
                "connection": "{{.warehouse_connection_id}}"
              },
              "policy": {
                "timeout": "0.00:05:00",
                "retry": 5,
                "retryIntervalInSeconds": 30,
                "secureInput": false,
                "secureOutput": false
              },
              "name": "Log_Success_Full",
              "dependsOn": [
                {
                  "activity": "Copy_Full",
                  "dependencyConditions": [
                    "Succeeded"
                  ]
                }
              ]
            },
            {
              "type": "Script",
              "typeProperties": {
                "database": "{{.warehouse_name}}",
                "scripts": [
                  {
                    "text": {
                      "type": "Expression",
                      "value": "@concat('EXEC [app].[usp_pipeline_log] @mode=''END'', @activity_run_id=''', concat(pipeline().RunId, '-', string(item().control_id)), ''', @control_id=', string(item().control_id), ', @status=''FAILED'', @rows_read=', string(coalesce(activity('Copy_Full').output?.rowsRead, 0)), ', @rows_written=', string(coalesce(activity('Copy_Full').output?.rowsCopied, 0)), ', @error_message=''', replace(string(coalesce(activity('Copy_Full').output?.errors[0]?.Message, 'Copy failed')), '''', ''''''), ''', @error_code=''', replace(string(coalesce(activity('Copy_Full').output?.errors[0]?.Code, 'Unknown')), '''', ''''''), '''')"
                    },
                    "type": "NonQuery"
                  }
                ],
                "scriptBlockExecutionTimeout": "02:00:00"
              },
              "externalReferences": {
                "connection": "{{.warehouse_connection_id}}"
              },
              "policy": {
                "timeout": "0.00:05:00",
                "retry": 5,
                "retryIntervalInSeconds": 30,
                "secureInput": false,
                "secureOutput": false
              },
              "name": "Log_Failure_Full",
              "dependsOn": [
                {
                  "activity": "Copy_Full",
                  "dependencyConditions": [
                    "Failed"
                  ]
                }
              ]
            }
          ]
        },
        "name": "ForEach_ControlRows",
        "dependsOn": [
          {
            "activity": "Lookup_ControlTable",
            "dependencyConditions": [
              "Succeeded"
            ]
          }
        ]
      }
    ],
    "parameters": {
      "advance_watermark_on_override": {
        "type": "String",
        "defaultValue": "false"
      },
      "environment": {
        "type": "String",
        "defaultValue": "{{.environment}}"
      },
      "override_from_date": {
        "type": "String",
        "defaultValue": ""
      },
      "override_to_date": {
        "type": "String",
        "defaultValue": ""
      },
      "pipeline_name": {
        "type": "String",
        "defaultValue": "pl_ingest_mcct"
      },
      "table_filter_csv": {
        "type": "String",
        "defaultValue": ""
      },
      "triggered_by": {
        "type": "String",
        "defaultValue": "manual"
      }
    },
    "variables": {},
    "annotations": []
  }
}
