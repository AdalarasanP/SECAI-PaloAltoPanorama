# SECAI-PaloAltoPanorama

Terraform-driven dual-region Palo Alto Panorama deployment on AWS, with HCP Terraform remote runs and a sanitized post-deployment operations model.

## What This Repository Is

This repository is a reusable template for deploying two Panorama instances (EAST and WEST) in AWS and preparing them for HA and cloud service onboarding.

It is intentionally organization-neutral:
- Environment-specific values are placeholder-based.
- GitHub and HCP Terraform integration values are externalized.
- Post-deployment operational steps are documented with sanitized variables.

## High-Level Flow

1. Push code to a feature branch.
2. GitHub Actions triggers a speculative plan workflow.
3. GitHub workflow uploads configuration to HCP Terraform workspace.
4. HCP Terraform executes plan/apply remotely using workspace environment variables.
5. AWS infrastructure is provisioned.
6. Panorama post-deployment configuration is performed in controlled phases.

## Repository Layout

- `.github/workflows/terraform-plan.yml`: Speculative plan on `feature/**` push.
- `.github/workflows/terraform-apply.yml`: Apply path after merged PR to `main`.
- `main.tf`, `provider.tf`, `locals.tf`, `data.tf`, `variables.tf`: Terraform infrastructure logic.
- `terraform.tfvars`: Environment values using REPLACE_ME placeholders.
- `docs/panorama-runbook-sanitized.md`: Sanitized operational sequence.
- `docs/panorama-variable-catalog.md`: Placeholder dictionary and sensitivity guidance.
- `docs/panorama-automation-matrix.md`: Terraform vs API vs manual responsibility matrix.
- `docs/panorama-phase-checklist.md`: Execution and validation checklist by phase.
- `docs/panorama-step-variable-mapping.md`: Runbook step-to-placeholder and execution mapping.

## Required External Configuration

## GitHub Repository Variables

Create these in GitHub Actions Variables:
- `TF_CLOUD_ORGANIZATION`
- `TF_WORKSPACE`

## GitHub Repository Secrets

Create these in GitHub Actions Secrets:
- `TERRAFORM_CLOUD_TOKEN`

## HCP Terraform Workspace Environment Variables

Set these in workspace variables and mark as sensitive:
- `AWS_ACCESS_KEY_ID`
- `AWS_SECRET_ACCESS_KEY`

## Terraform Workspace Settings

- Execution mode: Remote.
- Working directory: blank (repo root) unless code moves to subdirectory.
- Terraform version: pin to your chosen stable version and keep local/tooling aligned.

## Branching Strategy

- Use `feature/*` branches for change development and speculative planning.
- Merge approved changes into `main` for apply workflow.
- Keep risky post-deploy automation work isolated in dedicated feature branches.

Suggested branch model for upcoming work:
- `feature/panorama-config-template`: sanitization and variable modeling only.
- `feature/panorama-postdeploy-api`: optional API-driven post-deployment orchestration.

## What Terraform Should and Should Not Do

Terraform is responsible for:
- AWS infrastructure provisioning (instances, networking, security groups, tags).
- Guardrails and deterministic infrastructure state.

Terraform is not the right place for all tasks:
- Portal-driven operations (OTP generation, external certificate workflows).
- High-risk runtime sequencing (PAN-OS upgrades + HA encryption + plugin changes in one transaction).

Use the automation matrix to decide execution path per task:
- See `docs/panorama-automation-matrix.md`.

## Post-Deployment Operations

Use phased execution from the sanitized runbook:
- Base access and SG verification
- Device settings (DNS, NTP, timezone)
- Serial/provisioning/licensing prerequisites
- PAN-OS alignment
- HA setup and encryption
- Plugin and cloud verification
- Optional snapshot migration

Reference:
- `docs/panorama-runbook-sanitized.md`
- `docs/panorama-phase-checklist.md`
- `docs/panorama-step-variable-mapping.md`

## Variable Strategy

- Keep all environment-specific values as `REPLACE_ME_*` placeholders until target values are known.
- Keep sensitive values out of source control.
- Store one-time tokens and secrets in secure runtime stores.

Reference:
- `docs/panorama-variable-catalog.md`

## Safety and Stability Notes

- Do not bundle PAN-OS upgrade, HA encryption key exchange, and plugin installation into one unvalidated change window.
- Add validation checkpoints after each commit-producing operation.
- Keep rollback points before major version changes and snapshot imports.
- Validate HA health before and after encryption-related operations.

## Getting Started

1. Populate GitHub variables and secret.
2. Populate HCP workspace AWS credentials.
3. Fill `terraform.tfvars` placeholders for your target environment.
4. Push to a `feature/*` branch and verify speculative plan.
5. Complete phased post-deployment operations using the docs.
6. Merge to `main` only after successful validation gates.

## Current Status of This Template

- Organization-specific identifiers removed.
- Workflow wiring externalized through variables and secrets.
- Documentation expanded for deploy + operate + validate lifecycle.

Use this repository as a portable baseline across personal and future organizational environments by changing only external configuration and placeholder values.