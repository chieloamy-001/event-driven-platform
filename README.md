# Event-Driven Platform Engineering System

A production-grade, cloud-native platform engineering project simulating a distributed system using Kubernetes, Kafka, GitOps, and modern observability.

## 🏗️ Repository Structure

This repository follows a GitOps-centric layout, separating infrastructure-as-code, platform components, and application workloads.

- `infra/`: Infrastructure as Code (Terraform/Crossplane) for cluster and cloud resource provisioning.
- `clusters/`: Cluster-specific configurations and bootstrap manifests.
- `platform/`: Platform-level services (messaging, service mesh, observability).
  - `argo-cd/`: GitOps controller configuration.
  - `kafka/`: Event backbone configuration (Strimzi).
  - `istio/`: Service mesh and traffic management.
  - `monitoring/`: Prometheus, Grafana, and OpenTelemetry stack.
- `apps/`: Application workloads (Saleor, custom microservices).
- `.github/workflows/`: CI pipelines for building images and validating manifests.
- `scripts/`: Automation and helper scripts for local development and cluster setup.

## 🚀 Getting Started

*Note: This project is currently in the build phase.*

### Prerequisites
- [Kind](https://kind.sigs.k8s.io/) (highly recommended for this project)
- [kubectl](https://kubernetes.io/docs/tasks/tools/)
- [Argo CD CLI](https://argo-cd.readthedocs.io/en/stable/cli_installation/)

### Quick Start (Bootstrap)

To spin up the local cluster and initialize the GitOps engine, run:

```bash
./scripts/bootstrap-cluster.sh
```

This will:
1. Create a 3-node **Kind** cluster with port mappings for HTTP/HTTPS.
2. Install **Argo CD** into the `argocd` namespace.
3. Apply the **Root App of Apps** manifest (`clusters/management/root-app.yaml`), which connects this GitHub repository to your cluster.

## 🧠 Roadmap
- [x] **Milestone 1:** Foundation (Core Infra & Argo CD Bootstrap)
- [ ] **Milestone 2:** Stateful Backbone (Kafka, Postgres, Redis)
- [ ] **Milestone 3:** Workload (Saleor Deployment)
- [ ] **Milestone 4:** Service Mesh (Istio & mTLS)
- [ ] **Milestone 5:** Observability (OTel, Prometheus, Grafana)
- [ ] **Milestone 6:** Hardening (HPA, PDBs, Security)
