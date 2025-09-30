# DSE Platform Templates

**Production-ready infrastructure templates for AWS, SecOps, and Data Engineering services**

## Overview

This repository contains Infrastructure-as-Code (IaC) templates for deploying enterprise-grade AWS infrastructure, security operations, and data engineering platforms. All modules are designed for **on-demand deployment** with zero idle costs.

**Cost Model**: Store templates in GitHub (free), deploy only when needed for demos ($10-20 for 2-4 hours) or POCs ($200-300 for 1 week).

## Quick Start

### Deploy a Quick Demo (2-4 hours, $10-20)
```bash
./demo-scripts/deploy-demo.sh --profile secops --duration 4h --region us-east-1
```

### Deploy Week-Long POC ($200-300)
```bash
./demo-scripts/deploy-demo.sh --profile full-stack --duration 7d --client "Acme Corp"
```

### Tear Down Everything
```bash
./demo-scripts/teardown-all.sh --confirm
```

## Repository Structure

```
dse-platform-templates/
├── terraform-modules/
│   ├── aws-infrastructure/         # Infrastructure Solutions
│   │   ├── multi-cloud-management/
│   │   ├── eks-cluster/
│   │   ├── iac-automation/
│   │   ├── observability-stack/
│   │   ├── finops-platform/
│   │   └── sre-platform/
│   ├── secops-security/           # Security Solutions
│   │   ├── cspm-platform/
│   │   ├── iam-modernization/
│   │   ├── disaster-recovery/
│   │   ├── siem-stack/
│   │   ├── vuln-management/
│   │   └── zero-trust/
│   └── data-engineering/          # Data Platform Solutions
│       ├── modern-data-platform/
│       ├── dataops-automation/
│       ├── data-observability/
│       ├── streaming-platform/
│       ├── customer-data-platform/
│       └── databricks-optimization/
├── demo-scripts/                  # Deployment automation
├── documentation/                 # Architecture docs
└── examples/                      # Complete examples
```

## Service Categories

### AWS Infrastructure Solutions
- Multi-Cloud & Hybrid Cloud Management
- Kubernetes & Container Orchestration (EKS)
- Infrastructure as Code & Automation
- Observability & Monitoring Stack
- FinOps & Cloud Cost Optimization
- Site Reliability Engineering Practice

### SecOps & Security Solutions
- Cloud Security Posture Management (CSPM)
- Identity & Access Management Modernization
- Disaster Recovery & Business Continuity
- Security Information & Event Management (SIEM)
- Penetration Testing & Vulnerability Management
- Zero Trust Architecture Implementation

### Data Engineering Platform
- Modern Data Platform on AWS
- DataOps & Pipeline Automation
- Data Quality & Observability
- Real-Time Analytics & Streaming
- Customer Data Platform (CDP)
- Databricks & Snowflake Optimization

## Cost Optimization

### Storage Costs (Idle State)
| Component | Cost/Month |
|-----------|------------|
| S3 (templates, docs) | $5 |
| ECR (Docker images) | $5 |
| GitHub (public repo) | $0 |
| **Total Idle Cost** | **$10/month** |

### Deployment Costs (On-Demand)
| Deployment Type | Duration | Cost | Use Case |
|-----------------|----------|------|----------|
| Quick Demo | 2-4 hours | $10-20 | Sales presentations |
| Week-Long POC | 7 days | $200-300 | Client evaluation |
| Trial Account | 30 days | $50-150 | Enterprise trials |
| Production | Ongoing | Client pays | Signed contracts |

## Prerequisites

- AWS CLI configured with appropriate credentials
- Terraform >= 1.5
- Docker (for containerized modules)
- Required AWS permissions (see each module's README)

## Documentation

- [Full Repository Structure Guide](./documentation/REPOSITORY_STRUCTURE.md)
- [Website Integration Guide](./documentation/WEBSITE_INTEGRATION.md)
- [Deployment Guides](./documentation/deployment-guides/)
- [Architecture Diagrams](./documentation/architecture-diagrams/)

## Support

- **Documentation**: [GitHub Wiki](https://github.com/DataScience-EngineeringExperts/dse-platform-templates/wiki)
- **Issues**: [GitHub Issues](https://github.com/DataScience-EngineeringExperts/dse-platform-templates/issues)
- **Email**: ernest@thedataexperts.us
- **Website**: https://thedataexperts.us

## License

Apache License 2.0 - See [LICENSE](./LICENSE)

---

**Built by [Data Science & Engineering Experts, LLC](https://thedataexperts.us)**

*Ultra-low-cost platform showcase: $10/month idle, deploy only when needed*