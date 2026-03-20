# ConsenSys MetaMask DevSecOps Platform POC

A production-grade DevSecOps platform demonstrating CI/CD security gates, Kubernetes operations, LGTM observability, SOC2-aligned Terraform infrastructure, and DORA metric tracking — aligned with ConsenSys's Senior Staff DevOps Engineer requirements.

## Architecture

```
┌───────────────────────────────────────────────────────────────────────┐
│                     DevSecOps Pipeline                                │
│                                                                       │
│  GitHub Push → GitHub Actions Pipeline:                               │
│    ┌──────────┐  ┌──────────┐  ┌──────────┐  ┌──────────────────┐   │
│    │  Build   │→ │  Trivy   │→ │  Deploy  │→ │  DORA Metrics    │   │
│    │  + Test  │  │  Scan    │  │  Canary  │  │  Dashboard       │   │
│    └──────────┘  └──────────┘  └──────────┘  └──────────────────┘   │
│                                                                       │
│  AWS EKS Cluster (Multi-AZ HA):                                       │
│    MetaMask API Services  |  Infura RPC Nodes  |  Platform Tools      │
│                                                                       │
│  LGTM Observability Stack:                                            │
│    Loki (logs) | Grafana (dashboards) | Tempo (traces) | Mimir (metrics)│
│                                                                       │
│  SOC2 Infrastructure:                                                 │
│    WAF → ALB → EKS | Vault Secrets | Network Policies | DR Failover  │
└───────────────────────────────────────────────────────────────────────┘
```

## Components

| Component | Tool | Purpose |
|-----------|------|---------|
| CI/CD | GitHub Actions | Multi-stage: build, test, Trivy scan, Snyk, deploy |
| Container Orchestration | Kubernetes (EKS) | Multi-namespace platform with RBAC and Helm |
| Infrastructure | Terraform | AWS VPC, EKS, WAF, Route53, multi-AZ HA |
| Observability | LGTM Stack | Loki + Grafana + Tempo + Mimir |
| Secrets | HashiCorp Vault | Dynamic secrets with rotation |
| Security | Trivy + Snyk | Container and dependency scanning in CI |
| DORA Metrics | Grafana dashboards | Deployment frequency, MTTR, change failure rate |

## Project Structure

```
consensys-metamask-devsecops-platform-poc/
├── .github/
│   └── workflows/
│       ├── ci_security.yml      # Build + Trivy scan + Snyk audit
│       └── deploy_canary.yml    # Canary deployment to EKS with rollback
├── terraform/
│   ├── main.tf                  # EKS, VPC, WAF, Route53
│   ├── variables.tf
│   └── modules/
│       └── eks/                 # EKS cluster with multi-AZ node groups
├── monitoring/
│   ├── lgtm_stack.yaml          # Loki + Grafana + Tempo + Mimir deployment
│   ├── dora_dashboard.json      # Grafana DORA metrics dashboard
│   └── alert_rules.yml          # Platform SLO alert rules
├── scripts/
│   ├── dora_calculator.py       # DORA metrics from GitHub API
│   └── vault_secrets_rotate.py  # Secrets rotation automation
├── .gitignore
└── README.md
```

## Key Features

### 1. DevSecOps CI/CD Pipeline
- Trivy container vulnerability scanning (fail on CRITICAL)
- Snyk dependency audit with configurable severity threshold
- Automated canary deployment (10% → 50% → 100% traffic split)
- Automated rollback on health check failure

### 2. LGTM Observability
- Loki: log aggregation from all Kubernetes namespaces
- Grafana: unified dashboards for platform health and DORA metrics
- Tempo: distributed tracing for MetaMask API requests
- Mimir: long-term metrics storage with query federation

### 3. SOC2-Aligned Infrastructure
- WAF with rate limiting and geo-blocking rules
- Vault dynamic secrets with automatic rotation
- Kubernetes network policies (deny-all default, allowlist)
- Multi-AZ EKS with automated failover (RTO: 5 minutes)

### 4. DORA Metrics Dashboard
- Deployment Frequency: tracked per service, per environment
- Mean Time to Recovery: Prometheus alert firing → resolved
- Change Failure Rate: canary → rollback events
- Lead Time for Change: commit → production deploy time

## Author

Ram Gopal Reddy Basireddy
Senior DevOps / DevSecOps Engineer
[LinkedIn](https://www.linkedin.com/in/ram-ba-29b110261/) | [GitHub](https://github.com/ramagopalb)
