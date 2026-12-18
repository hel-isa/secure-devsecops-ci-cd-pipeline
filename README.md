# secure-devsecops-ci-cd-pipeline

[![CI](https://github.com/hel-isa/secure-devsecops-ci-cd-pipeline/actions/workflows/ci.yml/badge.svg)](https://github.com/hel-isa/secure-devsecops-ci-cd-pipeline/actions/workflows/ci.yml)
[![Security](https://github.com/hel-isa/secure-devsecops-ci-cd-pipeline/actions/workflows/security.yml/badge.svg)](https://github.com/hel-isa/secure-devsecops-ci-cd-pipeline/actions/workflows/security.yml)

A reference **secure CI/CD pipeline**: every security gate a modern application team needs (SAST, secrets, dependencies, IaC, containers, SBOM) wired into GitHub Actions around a small, deliberately hardened sample app.

## Why this exists
Most teams add security scanners one at a time, each with its own config, output and blocking rule, and nobody can say what a pull request is actually checked for. This repo shows the end state in one place: which control catches which class of risk, where it runs, and what blocks a merge. It doubles as a template to copy controls from and as the threat model those controls answer to ([THREAT_MODEL.md](THREAT_MODEL.md)).

## Pipeline at a glance

```mermaid
flowchart LR
    PR[Pull request] --> T[Build, test, lint]
    PR --> S[SAST: CodeQL + Semgrep]
    PR --> G[Secrets: Gitleaks]
    PR --> D[Dependencies: dependency-review,<br/>OSV-Scanner, pip-audit]
    PR --> I[IaC: Checkov]
    PR --> C[Container: Trivy + Grype]
    C --> B[SBOM: CycloneDX]
    S & G & D & I & C --> R[SARIF to GitHub code scanning]
    T & S & G & D & I & C --> M{Merge allowed?}
```

## What this repo showcases

### CI security controls (GitHub Actions)
- **SAST**
  - GitHub **CodeQL** (Python) – code scanning + SARIF upload
  - **Semgrep** – customizable rules + SARIF upload
- **Secret scanning**
  - **Gitleaks** – secrets detection (baseline-friendly)
- **Dependency security**
  - GitHub **dependency-review** (blocks risky PR dependency changes)
  - **OSV-Scanner** (Open Source Vulnerabilities)
  - **pip-audit** (Python dependencies)
- **Container security**
  - **Trivy** – image + filesystem scan + SARIF upload
  - **Grype** – image scan
- **IaC security**
  - **Checkov** – Terraform/Kubernetes/Helm scanning
- **SBOM + supply chain**
  - **CycloneDX SBOM** (application + container)
  - Optional: provenance/signing hooks (Cosign/SLSA) placeholders

### Secure coding practices (sample app)
- Minimal **Flask** API with:
  - input validation, safe error handling
  - security headers
  - structured logging
  - unit tests (pytest)
- **Dockerfile** with non-root user
- **Terraform** example with security-friendly defaults
- **Kubernetes** manifests with securityContext and network policy example

## Quick start (local)

```bash
python -m venv .venv
source .venv/bin/activate
pip install -r app/requirements.txt -r app/requirements-dev.txt
pytest -q
python app/app.py
```

Run local security checks:
```bash
make security
```

## Repo structure

- `app/` — sample Flask API + tests
- `infra/terraform/` — example Terraform
- `deploy/k8s/` — example Kubernetes manifests
- `scripts/` — helper scripts (sbom, scans)
- `.github/workflows/` — CI pipelines

## Notes
- This repository is designed to be **tool-complete** yet small enough to understand quickly.
- Tune fail thresholds in workflows depending on your org’s risk appetite.

## License
MIT

_Last updated: 2026-02-20_
