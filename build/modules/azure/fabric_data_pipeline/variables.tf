# ─── Identity ───────────────────────────────────────────────────────────────

variable "workspace_id" {
  type        = string
  description = "Fabric workspace ID where the Data Pipeline will be created."
}

variable "folder_id" {
  type        = string
  description = "Fabric workspace folder ID where the Data Pipeline will be created."
}

variable "display_name" {
  type        = string
  description = "Display name shown in the Fabric Portal."
}

variable "description" {
  type        = string
  description = "Description shown in the Fabric Portal."
  default     = "Control table driven pipeline: PostgreSQL → Lakehouse raw files (parquet) with full logging"
}

variable "pipeline_name_param_default" {
  type        = string
  description = "Default value for the pipeline_name parameter shown in the Fabric Portal run dialog."
  default     = ""
}


variable "warehouse_connection_id" {
  type        = string
  description = "Fabric connection ID for the warehouse (output of the fabric_connection module). Used by Script and Lookup activities to connect to app.pipeline_control and app.pipeline_log."

  validation {
    condition     = can(regex("^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$", var.warehouse_connection_id))
    error_message = "warehouse_connection_id must be a Fabric connection GUID; an empty value would deploy a pipeline with no warehouse connection."
  }
}

# ─── Control table + logging: Fabric Warehouse ───────────────────────────────






# ─── Source: PostgreSQL connection ───────────────────────────────────────────

variable "source_connection_id" {
  type        = string
  description = "Fabric connection ID for the source (PostgreSQL, Oracle or Dataverse). Used for all tables driven by the control table."

  validation {
    condition     = can(regex("^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$", var.source_connection_id))
    error_message = "source_connection_id must be a GUID. An empty value means the connection lookup missed."
  }
}

variable "source_type" {
  type        = string
  default     = "PostgreSql"
  description = "Source type: PostgreSql (default), Oracle, or Dataverse (FetchXML, FULL loads only). Sets the copy source type, dataset type and query property."

  validation {
    condition     = contains(["PostgreSql", "Oracle", "Dataverse"], var.source_type)
    error_message = "source_type must be PostgreSql, Oracle or Dataverse."
  }
}

# ─── Sink: Fabric Lakehouse Files ───────────────────────────────────────────

variable "lakehouse_name" {
  type        = string
  description = "Display name of the destination Fabric Lakehouse."
}

variable "lakehouse_id" {
  type        = string
  description = "Artifact ID of the destination Fabric Lakehouse."
}


variable "environment" {
  type        = string
  description = "Environment name written to app.pipeline_log (e.g. DEV, TEST, PROD)."
  default     = "DEV"
}

# ─── Execution ───────────────────────────────────────────────────────────────

variable "parallel_copies" {
  type        = number
  description = "Max number of tables to copy in parallel within the same ForEach batch."
  default     = 10
}

variable "activity_timeout" {
  type        = string
  description = "Timeout per Copy activity in d.HH:MM:SS format."
  default     = "0.12:00:00"
}

variable "activity_retry" {
  type        = number
  description = "Number of retry attempts per activity on failure."
  default     = 0
}

variable "triggered_by_default" {
  type        = string
  description = "Default value for the triggered_by pipeline parameter."
  default     = "manual"
}

variable "sink_warehouse_name" {
  type        = string
  description = <<-DESC
    Display name of the Fabric Warehouse. Written into the `database` field of
    the control-table Lookup datasets and every logging Script activity, so the
    generic SQL connection knows which database to run against.

    No default on purpose: the previous hardcoded default silently pointed at a
    warehouse that no longer exists. Pass it from the warehouse module, e.g.
    sink_warehouse_name = module.fabric_warehouse_01.warehouse.display_name
  DESC

  validation {
    condition     = length(trimspace(var.sink_warehouse_name)) > 0
    error_message = "sink_warehouse_name must be the warehouse display name, not an empty string."
  }
}

variable "watermark_lag_days" {
  type    = number
  default = 7
}