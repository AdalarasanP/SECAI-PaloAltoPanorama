# Panorama Deployment Phase Checklist

Use this checklist to execute safely and validate outcomes after each phase.

## Phase 0: Pre-Flight
- Terraform Cloud workspace exists and is reachable from GitHub workflows.
- GitHub repository variables are set:
  - TF_CLOUD_ORGANIZATION
  - TF_WORKSPACE
- GitHub repository secret is set:
  - TERRAFORM_CLOUD_TOKEN
- HCP workspace environment variables are set and sensitive:
  - AWS_ACCESS_KEY_ID
  - AWS_SECRET_ACCESS_KEY
- All REPLACE_ME_* values are reviewed and mapped for current environment.

## Phase 1: Infrastructure Provisioning
- Terraform plan run succeeds for target branch.
- EAST and WEST instances are deployed with expected AMIs and instance types.
- Security groups include management and HA ports per policy.
- Management IPs are reachable from approved admin and automation networks.

## Phase 2: Base Device Configuration
- Admin password reset completed on both nodes.
- DNS configured to local resolver.
- NTP configured and synchronized.
- Timezone set correctly.
- Node commits complete without warnings requiring remediation.

## Phase 3: Version and Update Alignment
- Update checks complete on both nodes.
- PAN-OS version aligns to target version.
- Plugin compatibility with target PAN-OS validated.

## Phase 4: HA Enablement
- EAST configured as Primary and WEST as Secondary.
- Peer IP and peer serial values validated in both directions.
- Path monitoring state matches policy.
- HA state healthy and stable after commits.

## Phase 5: Certificates and Encryption
- Device certificates generated and imported/applied successfully.
- HA encryption enabled on both peers.
- HA key export/import completed in both directions.
- HA status remains healthy after encryption changes.

## Phase 6: Cloud Service Integration
- Plugin installed and synced on both nodes.
- License retrieval succeeds on both nodes.
- OTP verification succeeds for each serial.
- Cloud service status shows healthy registration.

## Phase 7: Optional Snapshot Migration
- Source snapshot exported and archived.
- Snapshot imported to target Panorama.
- Imported objects/templates/device groups validated.
- Post-import commit and health validation complete.

## Exit Criteria
- All phase checks passed.
- No unresolved commit errors.
- HA healthy and stable.
- Version and plugin state aligned.
- Operational handoff notes completed.
