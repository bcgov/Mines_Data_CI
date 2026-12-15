#!/usr/bin/env python3
"""One-time setup for the Pipeline Monitoring semantic model.

Run once by hand per workspace after fabric.yml has published the model. No
workflow calls this script. The model is in Import mode (it reads
app.pipeline_log and app.pipeline_control from the warehouse), so after
fabric-cicd publishes it, it needs three things that the item definition cannot
carry:

  1. Credentials: bind it to the warehouse's shareable cloud connection
     (the same connection the ingest pipelines use for logging).
  2. A refresh schedule: after each pipeline run (08:00 and 17:00 Pacific).
  3. A first refresh, so the report shows data right away.

Environment variables:
    FABRIC_WORKSPACE_ID      target workspace GUID
    AZURE_TENANT_ID / AZURE_CLIENT_ID / AZURE_CLIENT_SECRET
    MONITOR_CONNECTION_ID    optional: GUID of the warehouse connection
                             (Manage connections and gateways). Unset → binding
                             is skipped and credentials must be set by hand once.
    MONITOR_MODEL_NAME       default "Pipeline Monitoring Semantic Model"
    MONITOR_REFRESH_TIMES    default "09:00,12:00,18:00" (Pacific)

Every step is best effort: a failure prints a warning with the manual fix and
the script exits 0, so read the output to confirm that each step worked.
"""

import os
import sys

import requests
from azure.identity import ClientSecretCredential

PBI_API = "https://api.powerbi.com/v1.0/myorg"
EMPTY_GUID = "00000000-0000-0000-0000-000000000000"


def warn(msg: str) -> None:
    # GitHub Actions annotation, plain text elsewhere.
    print(f"::warning::{msg}" if os.environ.get("GITHUB_ACTIONS") else f"WARNING: {msg}")


def main() -> int:
    try:
        workspace_id = os.environ["FABRIC_WORKSPACE_ID"]
        credential = ClientSecretCredential(
            tenant_id=os.environ["AZURE_TENANT_ID"],
            client_id=os.environ["AZURE_CLIENT_ID"],
            client_secret=os.environ["AZURE_CLIENT_SECRET"],
        )
    except KeyError as missing:
        warn(f"configure_monitoring: {missing} is not set; skipping.")
        return 0

    model_name = os.environ.get("MONITOR_MODEL_NAME", "Pipeline Monitoring Semantic Model")
    connection_id = os.environ.get("MONITOR_CONNECTION_ID", "").strip()
    times = [t.strip() for t in os.environ.get("MONITOR_REFRESH_TIMES", "09:00,12:00,18:00").split(",") if t.strip()]

    token = credential.get_token("https://analysis.windows.net/powerbi/api/.default").token
    s = requests.Session()
    s.headers["Authorization"] = f"Bearer {token}"
    base = f"{PBI_API}/groups/{workspace_id}/datasets"

    r = s.get(base, timeout=60)
    r.raise_for_status()
    match = [d for d in r.json().get("value", []) if d["name"] == model_name]
    if not match:
        warn(f"'{model_name}' not found in workspace {workspace_id}; was it published?")
        return 0
    model_id = match[0]["id"]
    print(f"Model: {model_name} ({model_id})")

    bound = False
    if connection_id:
        # Shareable cloud connections are bound with the empty gateway GUID.
        r = s.post(f"{base}/{model_id}/Default.BindToGateway", timeout=60,
                   json={"gatewayObjectId": EMPTY_GUID, "datasourceObjectIds": [connection_id]})
        if r.ok:
            bound = True
            print(f"Bound to connection {connection_id}")
        else:
            warn(f"Could not bind '{model_name}' to connection {connection_id}: {r.status_code} {r.text[:300]}. "
                 "Fix once by hand: model Settings → Gateway and cloud connections → map to the warehouse connection.")
    else:
        print("MONITOR_CONNECTION_ID not set: skipping connection binding.")

    r = s.patch(f"{base}/{model_id}/refreshSchedule", timeout=60, json={"value": {
        "enabled": True,
        "days": ["Sunday", "Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday"],
        "times": times,
        "localTimeZoneId": "Pacific Standard Time",
        "notifyOption": "NoNotification",
    }})
    if r.ok:
        print(f"Refresh schedule: daily at {', '.join(times)} Pacific")
    else:
        warn(f"Could not set the refresh schedule: {r.status_code} {r.text[:300]}. "
             "This usually means the model has no credentials yet; set them, then re-run this script.")

    r = s.post(f"{base}/{model_id}/refreshes", timeout=60, json={"notifyOption": "NoNotification"})
    if r.status_code in (200, 202):
        print("Refresh started")
    else:
        warn(f"Could not start a refresh: {r.status_code} {r.text[:300]}"
             + ("" if bound else " (the model has no bound credentials yet)"))
    return 0


if __name__ == "__main__":
    try:
        sys.exit(main())
    except Exception as exc:  # best effort: report it as a warning
        warn(f"configure_monitoring failed: {exc}")
        sys.exit(0)
