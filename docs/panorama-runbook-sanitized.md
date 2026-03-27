# Panorama Post-Deployment Runbook (Sanitized)

This runbook converts organization-specific operational steps into reusable, environment-neutral guidance for dual-region Panorama deployments on AWS.

## Scope
- Two Panorama nodes: EAST and WEST
- AWS Marketplace Panorama AMI
- HA pairing between nodes
- Optional Cortex Data Lake onboarding
- Optional migration of named configuration snapshot from an on-prem Panorama

## Inputs
Use placeholders and set concrete values outside this runbook.

- REPLACE_ME_PANORAMA_HOST_EAST
- REPLACE_ME_PANORAMA_HOST_WEST
- REPLACE_ME_PANORAMA_MGMT_IP_EAST
- REPLACE_ME_PANORAMA_MGMT_IP_WEST
- REPLACE_ME_PANORAMA_SERIAL_EAST
- REPLACE_ME_PANORAMA_SERIAL_WEST
- REPLACE_ME_PANORAMA_TIMEZONE
- REPLACE_ME_PANORAMA_DNS_PRIMARY
- REPLACE_ME_PANORAMA_NTP_PRIMARY
- REPLACE_ME_PANORAMA_NTP_SECONDARY
- REPLACE_ME_PANORAMA_TARGET_PANOS_VERSION
- REPLACE_ME_PANORAMA_PLUGIN_NAME
- REPLACE_ME_PANORAMA_PLUGIN_VERSION
- REPLACE_ME_CORTEX_DATALAKE_OTP_EAST (sensitive)
- REPLACE_ME_CORTEX_DATALAKE_OTP_WEST (sensitive)

## Phase 1: Base Access and Network Validation
1. Log in to EAST and WEST Panorama with key pair access and reset the default admin password.
2. Validate instance security group rules include management access ports:
   - tcp/22
   - tcp/443
   - tcp/3978
   - tcp/28443
3. Validate HA traffic rules between EAST and WEST include:
   - tcp/28769
   - tcp/28260
   - icmp
4. Confirm the additional HA TCP port requirement from your environment policy (original source has one ambiguous entry).

## Phase 2: Initial Device Settings
1. On both nodes, set management DNS to REPLACE_ME_PANORAMA_DNS_PRIMARY.
2. Set timezone to REPLACE_ME_PANORAMA_TIMEZONE.
3. Configure NTP servers:
   - Primary: REPLACE_ME_PANORAMA_NTP_PRIMARY
   - Secondary: REPLACE_ME_PANORAMA_NTP_SECONDARY
4. Commit on each node.

## Phase 3: Provisioning, Serials, and Licensing Preconditions
1. Use your provisioning system to generate or register serials for EAST and WEST.
2. Enter the serials on each corresponding Panorama node.
3. Trigger update checks from:
   - Panorama software
   - Dynamic updates
   - Plugins
   - Device management software and plugin views

## Phase 4: PAN-OS Alignment
1. Upgrade both nodes to REPLACE_ME_PANORAMA_TARGET_PANOS_VERSION.
2. Reboot and verify post-upgrade health before HA configuration.
3. Do not combine PAN-OS upgrade and HA encryption changes in a single unvalidated step.

## Phase 5: HA Configuration
1. On EAST:
   - Enable HA
   - Set peer IP to WEST management/HA IP
   - Set peer serial to WEST serial
   - Set election priority to Primary
   - Disable path monitoring
   - Commit
2. On WEST:
   - Enable HA
   - Set peer IP to EAST management/HA IP
   - Set peer serial to EAST serial
   - Set election priority to Secondary
   - Disable path monitoring
   - Commit
3. Reconfirm DNS and timezone after HA commits.

## Phase 6: Certificates and HA Encryption
1. Generate device certificates from your external certificate workflow.
2. Import/get certificates on each node.
3. Enable HA encryption from the HA settings tab.
4. Export HA key from EAST and import to WEST.
5. Export HA key from WEST and import to EAST.
6. Commit and validate HA from dashboard and HA status views.

## Phase 7: Plugin and Cortex Data Lake Integration
1. Install plugin REPLACE_ME_PANORAMA_PLUGIN_NAME version REPLACE_ME_PANORAMA_PLUGIN_VERSION.
2. Ensure sync-to-peer is enabled where supported.
3. Retrieve license keys from the license server on both nodes.
4. Generate OTPs per serial from your cloud portal.
5. Verify each node with its node-specific OTP.

## Phase 8: Optional Config Migration
1. On source Panorama, save and export a named configuration snapshot.
2. On target Panorama, import named snapshot.
3. Validate imported objects, templates, and device groups before broad commit.

## Validation Gates
- Both nodes reachable on management IPs and UI.
- HA state healthy (active/passive as expected).
- PAN-OS and plugin versions match target.
- Licenses and cloud verification successful.
- NTP synchronized and timezone correct.

## Safety Notes
- Stage major operations. Avoid stacking upgrade, HA encryption, and plugin operations in one untested commit window.
- Keep rollback points before PAN-OS upgrade and before snapshot import.
- Treat OTPs, keys, and certificate blobs as sensitive and never store them in plain-text tfvars.
