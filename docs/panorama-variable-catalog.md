# Panorama Variable Catalog (Sanitized)

This catalog maps deployment and post-deployment inputs to reusable placeholders.

## Conventions
- Prefix all placeholders with REPLACE_ME_.
- Keep secrets out of Terraform variable files when possible.
- Prefer HCP Terraform sensitive environment variables for credentials and one-time tokens.

## Infrastructure Variables (Terraform)

| Placeholder | Type | Sensitivity | Description | Recommended Location |
|---|---|---|---|---|
| REPLACE_ME_AWS_REGION_EAST | string | low | AWS region for EAST Panorama | terraform.tfvars |
| REPLACE_ME_AWS_REGION_WEST | string | low | AWS region for WEST Panorama | terraform.tfvars |
| REPLACE_ME_VPC_ID_EAST | string | low | EAST VPC ID | terraform.tfvars |
| REPLACE_ME_VPC_ID_WEST | string | low | WEST VPC ID | terraform.tfvars |
| REPLACE_ME_SUBNET_ID_EAST | string | low | EAST subnet ID | terraform.tfvars |
| REPLACE_ME_SUBNET_ID_WEST | string | low | WEST subnet ID | terraform.tfvars |
| REPLACE_ME_AMI_ID_EAST | string | low | EAST Panorama AMI ID | terraform.tfvars |
| REPLACE_ME_AMI_ID_WEST | string | low | WEST Panorama AMI ID | terraform.tfvars |
| REPLACE_ME_INSTANCE_TYPE | string | low | EC2 instance type | terraform.tfvars |
| REPLACE_ME_KEY_PAIR_EAST | string | medium | EAST key pair | terraform.tfvars |
| REPLACE_ME_KEY_PAIR_WEST | string | medium | WEST key pair | terraform.tfvars |
| REPLACE_ME_PANORAMA_NAME_EAST | string | low | EAST instance name | terraform.tfvars |
| REPLACE_ME_PANORAMA_NAME_WEST | string | low | WEST instance name | terraform.tfvars |
| REPLACE_ME_PRIVATE_IP_EAST | string | low | EAST management IP | terraform.tfvars |
| REPLACE_ME_PRIVATE_IP_WEST | string | low | WEST management IP | terraform.tfvars |
| REPLACE_ME_PEER_IP_EAST_CIDR | string | low | WEST ingress allowlist to EAST peer | terraform.tfvars |
| REPLACE_ME_PEER_IP_WEST_CIDR | string | low | EAST ingress allowlist to WEST peer | terraform.tfvars |

## Tag and Metadata Variables (Terraform)

| Placeholder | Type | Sensitivity | Description | Recommended Location |
|---|---|---|---|---|
| REPLACE_ME_CREATED_BY | string | low | Resource creator tag | terraform.tfvars |
| REPLACE_ME_DEPARTMENT | string | low | Department tag | terraform.tfvars |
| REPLACE_ME_OWNER | string | low | Owner tag | terraform.tfvars |
| REPLACE_ME_DOMAIN | string | low | Domain tag | terraform.tfvars |
| REPLACE_ME_DUD | string | medium | Billing/chargeback code | terraform.tfvars |
| REPLACE_ME_PROJECT | string | low | Project tag | terraform.tfvars |
| REPLACE_ME_WITH_NO_SECURITYSCAN_TAG | string | low | Cloudservice policy tag | terraform.tfvars |

## Security Group Rule Placeholders

| Placeholder | Type | Sensitivity | Description | Recommended Location |
|---|---|---|---|---|
| REPLACE_ME_PL_ADMINS | string | low | Prefix list for admin access | terraform.tfvars + data mapping |
| REPLACE_ME_PL_MONITORING | string | low | Prefix list for monitoring sources | terraform.tfvars + data mapping |
| REPLACE_ME_AWS_ALLOWED_PORTS_PUBLIC | list(number) | low | Management ports (22/443/3978/28443) | documentation + rules |
| REPLACE_ME_AWS_ALLOWED_PORTS_HA | list(number) | low | HA ports (validate exact required set) | documentation + rules |

## Panorama Runtime Configuration Variables

| Placeholder | Type | Sensitivity | Description | Recommended Location |
|---|---|---|---|---|
| REPLACE_ME_PANORAMA_HOST_EAST | string | low | EAST Panorama hostname/FQDN | API input or runbook |
| REPLACE_ME_PANORAMA_HOST_WEST | string | low | WEST Panorama hostname/FQDN | API input or runbook |
| REPLACE_ME_PANORAMA_MGMT_IP_EAST | string | low | EAST management IP | API input or runbook |
| REPLACE_ME_PANORAMA_MGMT_IP_WEST | string | low | WEST management IP | API input or runbook |
| REPLACE_ME_PANORAMA_SERIAL_EAST | string | medium | EAST serial | API input or runbook |
| REPLACE_ME_PANORAMA_SERIAL_WEST | string | medium | WEST serial | API input or runbook |
| REPLACE_ME_PANORAMA_TIMEZONE | string | low | Target timezone | API input or runbook |
| REPLACE_ME_PANORAMA_DNS_PRIMARY | string | low | Management DNS | API input or runbook |
| REPLACE_ME_PANORAMA_NTP_PRIMARY | string | low | Primary NTP | API input or runbook |
| REPLACE_ME_PANORAMA_NTP_SECONDARY | string | low | Secondary NTP | API input or runbook |
| REPLACE_ME_PANORAMA_TARGET_PANOS_VERSION | string | low | Target PAN-OS version | API input or runbook |
| REPLACE_ME_PANORAMA_PLUGIN_NAME | string | low | Plugin package name | API input or runbook |
| REPLACE_ME_PANORAMA_PLUGIN_VERSION | string | low | Plugin package version | API input or runbook |
| REPLACE_ME_PANORAMA_HA_PRIORITY_EAST | string | low | Primary/Secondary setting | API input or runbook |
| REPLACE_ME_PANORAMA_HA_PRIORITY_WEST | string | low | Primary/Secondary setting | API input or runbook |
| REPLACE_ME_PANORAMA_HA_PATH_MONITORING_ENABLED | bool | low | HA path monitoring flag | API input or runbook |
| REPLACE_ME_PANORAMA_HA_ENCRYPTION_ENABLED | bool | low | HA encryption flag | API input or runbook |

## Sensitive Operational Inputs

| Placeholder | Type | Sensitivity | Description | Recommended Location |
|---|---|---|---|---|
| REPLACE_ME_TERRAFORM_CLOUD_TOKEN | string | high | HCP Terraform API token | GitHub secret |
| REPLACE_ME_AWS_ACCESS_KEY_ID | string | high | AWS access key ID | HCP env var (sensitive) |
| REPLACE_ME_AWS_SECRET_ACCESS_KEY | string | high | AWS secret key | HCP env var (sensitive) |
| REPLACE_ME_CORTEX_DATALAKE_OTP_EAST | string | high | EAST OTP for verification | external secure store/runtime |
| REPLACE_ME_CORTEX_DATALAKE_OTP_WEST | string | high | WEST OTP for verification | external secure store/runtime |
| REPLACE_ME_DEVICE_CERT_BLOB_EAST | string | high | EAST certificate material | secure secret store |
| REPLACE_ME_DEVICE_CERT_BLOB_WEST | string | high | WEST certificate material | secure secret store |

## Notes
- Keep OTPs and certificate blobs out of source control.
- If a value is generated in an external portal, treat it as runtime input and not a static Terraform variable.
- Validate HA port matrix with your current PAN-OS documentation before codifying strict SG rules.
