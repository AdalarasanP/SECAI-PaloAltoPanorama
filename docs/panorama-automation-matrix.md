# Panorama Automation Matrix

This matrix decides where each task should execute: Terraform, post-deploy API, or manual operations.

## Legend
- Terraform: Provisioning and cloud infrastructure controls.
- API: Post-deploy Panorama configuration through API or scripted CLI.
- Manual: External portals or one-time interactive operations.

| Runbook Area | Terraform | API | Manual | Notes |
|---|---|---|---|---|
| EC2 deployment, networking, SG baseline | Yes | No | No | Native IaC scope |
| Ensure management ports are open | Yes | No | No | SG/NACL policy in Terraform |
| Ensure HA ports are open between peers | Yes | No | No | Must confirm exact PAN-OS HA port requirements |
| First login and admin password reset | No | Limited | Yes | Usually bootstrap/manual due to initial trust setup |
| Set DNS/NTP/timezone | No | Yes | Yes | API path preferred after device is reachable |
| Serial number assignment workflow | No | Partial | Yes | Depends on external provisioning system |
| Software update checks | No | Yes | Yes | Can be scripted but keep staged gates |
| PAN-OS upgrade | No | Partial | Yes | High-risk; run in controlled maintenance window |
| HA enablement and peer registration | No | Yes | Yes | Scriptable with strict sequencing |
| HA encryption key exchange | No | Partial | Yes | Usually semi-manual for key transfer handling |
| Plugin download/install/sync | No | Yes | Yes | Scriptable but verify compatibility first |
| Cortex Data Lake inventory + OTP generation | No | No | Yes | External portal workflow |
| License retrieval and OTP verification | No | Partial | Yes | Retrieval may be API-capable; OTP still external |
| Snapshot export from source Panorama | No | No | Yes | External source workflow |
| Snapshot import to target Panorama | No | Yes | Yes | API possible in some paths; validate import checks |

## Recommended Delivery Paths

## Path A: Infrastructure + Runbook (low risk first)
1. Keep Terraform focused on AWS deployment and security guardrails.
2. Execute sanitized runbook for post-deploy operations.
3. Capture manual checkpoints and evidence in change records.

## Path B: Infrastructure + Post-Deploy API Orchestration
1. Keep Terraform focused on AWS deployment.
2. Use separate automation scripts/workflow for post-deploy Panorama API steps.
3. Add idempotency and commit-status checks between each major API action.
4. Keep portal-driven items (OTPs, external certs) as manual gates.

## Risk Controls
- Do not perform PAN-OS upgrade, HA encryption changes, and plugin install in one transaction.
- Insert validation gates after each commit-producing action.
- Enforce peer health checks before enabling HA encryption.
- Keep rollback snapshots before risky changes.
