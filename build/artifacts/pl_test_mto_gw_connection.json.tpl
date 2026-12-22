{
  "name": "pl_test_mto_gw_connection",
  "properties": {
    "description": "Connection test only: logs in to MTO TEST (Oracle) through the VNet data gateway. Reads no tables, writes nothing.",
    "activities": [
      {
        "name": "Check_Connection",
        "type": "Lookup",
        "dependsOn": [],
        "policy": {
          "timeout": "0.00:15:00",
          "retry": 0,
          "retryIntervalInSeconds": 30,
          "secureOutput": false,
          "secureInput": false
        },
        "typeProperties": {
          "source": {
            "type": "OracleSource",
            "oracleReaderQuery": "SELECT 'connected' AS STATUS, SYS_CONTEXT('USERENV', 'DB_NAME') AS DATABASE_NAME FROM DUAL",
            "queryTimeout": "00:05:00"
          },
          "firstRowOnly": true,
          "datasetSettings": {
            "annotations": [],
            "type": "OracleTable",
            "schema": [],
            "typeProperties": {},
            "externalReferences": {
              "connection": "{{.connection_id}}"
            }
          }
        }
      }
    ],
    "annotations": []
  }
}
