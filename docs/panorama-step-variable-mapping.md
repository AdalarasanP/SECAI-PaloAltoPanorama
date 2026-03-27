# Panorama Runbook Step to Variable Mapping

This document maps the provided operational steps (1 to 89) to sanitized placeholders and execution method.

## Execution Types
- Terraform: Infrastructure provisioning and security controls.
- API: Post-deploy configuration via Panorama API or scripted automation.
- Manual: External portals, one-time interactive steps, or key material exchange.

## Step Mapping Table

| Step(s) | Action Summary | Placeholder Variables | Execution Type | Notes |
|---|---|---|---|---|
| 1 | First login and admin password reset on EAST/WEST | REPLACE_ME_PANORAMA_MGMT_IP_EAST, REPLACE_ME_PANORAMA_MGMT_IP_WEST | Manual | Keep initial credential handling out of source control. |
| 2 | Allow management ports in SG | REPLACE_ME_AWS_ALLOWED_PORTS_PUBLIC | Terraform | Include tcp/22, tcp/443, tcp/3978, tcp/28443. |
| 3 | Allow HA ports between EAST/WEST | REPLACE_ME_AWS_ALLOWED_PORTS_HA, REPLACE_ME_PEER_IP_EAST_CIDR, REPLACE_ME_PEER_IP_WEST_CIDR | Terraform | Confirm ambiguous port from source notes before finalizing. |
| 4 | Set AWS local DNS in Management Services | REPLACE_ME_PANORAMA_DNS_PRIMARY | API/Manual | Usually safe after base bring-up. |
| 5 | Provision Panorama and generate serials in external system | REPLACE_ME_PANORAMA_SERIAL_EAST, REPLACE_ME_PANORAMA_SERIAL_WEST | Manual | Depends on external provisioning system. |
| 6 | Set serials and timezone on each Panorama | REPLACE_ME_PANORAMA_SERIAL_EAST, REPLACE_ME_PANORAMA_SERIAL_WEST, REPLACE_ME_PANORAMA_TIMEZONE | API/Manual | Commit per node and validate. |
| 7 | Check software, dynamic updates, plugins | REPLACE_ME_PANORAMA_TARGET_PANOS_VERSION, REPLACE_ME_PANORAMA_PLUGIN_NAME | API/Manual | Use staged checks before upgrades. |
| 8 | Upgrade to target PAN-OS version | REPLACE_ME_PANORAMA_TARGET_PANOS_VERSION | Manual/API | High risk. Use maintenance window and rollback plan. |
| 9a.i-ix | Configure HA on EAST (primary) and commit | REPLACE_ME_PANORAMA_PEER_IP_WEST, REPLACE_ME_PANORAMA_SERIAL_WEST, REPLACE_ME_PANORAMA_HA_PRIORITY_EAST, REPLACE_ME_PANORAMA_HA_PATH_MONITORING_ENABLED | API/Manual | Set priority to primary; disable path monitoring if policy requires. |
| 9b.i-vii | Configure HA on WEST (secondary) and commit | REPLACE_ME_PANORAMA_PEER_IP_EAST, REPLACE_ME_PANORAMA_SERIAL_EAST, REPLACE_ME_PANORAMA_HA_PRIORITY_WEST, REPLACE_ME_PANORAMA_HA_PATH_MONITORING_ENABLED | API/Manual | Set priority to secondary; commit after validation. |
| 10 | Re-validate/set DNS after HA changes | REPLACE_ME_PANORAMA_DNS_PRIMARY | API/Manual | Good post-HA sanity check. |
| 11 | Generate device certificates from external system | REPLACE_ME_DEVICE_CERT_BLOB_EAST, REPLACE_ME_DEVICE_CERT_BLOB_WEST | Manual | Sensitive artifacts. |
| 14-22 | Select serials and get certificates on each node | REPLACE_ME_PANORAMA_SERIAL_EAST, REPLACE_ME_PANORAMA_SERIAL_WEST, REPLACE_ME_DEVICE_CERT_BLOB_EAST, REPLACE_ME_DEVICE_CERT_BLOB_WEST | Manual/API | Treat certificate data as high sensitivity. |
| 28 | Enable HA encryption from EAST | REPLACE_ME_PANORAMA_HA_ENCRYPTION_ENABLED | API/Manual | Validate peer health first. |
| 30-37 | Configure NTP and commit on both nodes | REPLACE_ME_PANORAMA_NTP_PRIMARY, REPLACE_ME_PANORAMA_NTP_SECONDARY | API/Manual | Ensure both peers have synchronized time sources. |
| 38-47 | Export/import HA keys in both directions | REPLACE_ME_HA_KEY_EXPORT_PATH_EAST, REPLACE_ME_HA_KEY_EXPORT_PATH_WEST | Manual | Handle key files securely; do not store in repo. |
| 48 | Validate HA health from dashboard | REPLACE_ME_PANORAMA_HOST_EAST, REPLACE_ME_PANORAMA_HOST_WEST | API/Manual | Confirm active/passive role and sync state. |
| 50-51 | Final timezone and path monitoring checks | REPLACE_ME_PANORAMA_TIMEZONE, REPLACE_ME_PANORAMA_HA_PATH_MONITORING_ENABLED | API/Manual | Apply on primary and verify peer sync. |
| 52-55 | Add serials to cloud inventory app | REPLACE_ME_PANORAMA_SERIAL_EAST, REPLACE_ME_PANORAMA_SERIAL_WEST | Manual | External portal operation. |
| 56-68 | Download/install cloud services plugin on both nodes | REPLACE_ME_PANORAMA_PLUGIN_NAME, REPLACE_ME_PANORAMA_PLUGIN_VERSION, REPLACE_ME_PANORAMA_SYNC_TO_PEER_ENABLED | API/Manual | Verify plugin-to-PAN-OS compatibility. |
| 69-72 | Generate OTPs per serial in portal | REPLACE_ME_CORTEX_DATALAKE_OTP_EAST, REPLACE_ME_CORTEX_DATALAKE_OTP_WEST | Manual | OTPs are short-lived sensitive values. |
| 73-81 | Retrieve licenses and verify OTP on each node | REPLACE_ME_CORTEX_DATALAKE_OTP_EAST, REPLACE_ME_CORTEX_DATALAKE_OTP_WEST | API/Manual | Execute separately on EAST and WEST. |
| 82-85 | Save/export named snapshot from source Panorama | REPLACE_ME_ONPREM_PANORAMA_HOST, REPLACE_ME_ONPREM_PANORAMA_SNAPSHOT_NAME, REPLACE_ME_CONFIG_SNAPSHOT_FILENAME | Manual | External source system action. |
| 86-89 | Import named snapshot to EAST target | REPLACE_ME_CONFIG_SNAPSHOT_FILENAME | API/Manual | Validate objects and commit in controlled order. |

## Storage and Security Guidance
- Keep infrastructure values in `terraform.tfvars` placeholders until real environment values are ready.
- Keep secrets and sensitive operational tokens out of git.
- Put AWS credentials in HCP Terraform sensitive environment variables.
- Put HCP API token in GitHub repository secret.
- Keep OTPs/certificates/key files in approved secure stores only.

## Open Items Requiring Confirmation
- Confirm the exact HA TCP port that appears ambiguous in the original source notes (listed as tcp/28 in one entry).
- Confirm whether PAN-OS upgrade target remains fixed at 11.0.3-h3 for all environments.
