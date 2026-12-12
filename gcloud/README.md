[![GCloud Infrastructure Release](https://github.com/vegito-app/gcloud/actions/workflows/main.yml/badge.svg)](https://github.com/vegito-app/gcloud/actions/workflows/main.yml)
![Release Version](https://img.shields.io/github/v/release/vegito-app/gcloud?sort=semver)

---

# ☁️ Vegito GCloud Toolkit

## 🧠 Overview

This repository provides a **reusable abstraction layer over `gcloud`**, designed to standardize infrastructure operations across multiple projects.

It is used as a shared component (via **git subtree**) in:

- `vegito-app-infra`
- `vegito-payment-infra`

👉 This repository is part of a broader **platform engineering approach**, enabling consistent, reproducible, and automated infrastructure workflows on Google Cloud.

---

## 🎯 Goals

- Standardize GCP operations across repositories
- Reduce duplication of infrastructure scripts
- Provide a stable CLI interface via `Makefile`
- Enable reproducible CI/CD workflows
- Centralize IAM, registry, and service management

---

## ⚙️ Features

- 🔐 IAM management (service accounts, keys, permissions)
- 🐳 Artifact Registry management (public/private)
- ☁️ GCloud configuration helpers
- 🔥 Firebase configuration
- 🧱 Compute and service operations
- 🧩 CI/CD metadata collection (used for release generation)

---

## 🚀 Usage

All operations are exposed via a unified Makefile interface:

```bash
make gcloud-services-list-enabled
make gcloud-docker-repository-public-images-list
make gcloud-auth-login-sa
```

---

## 🔗 Integration

This repository is embedded into infrastructure projects using **git subtree**, ensuring:

- versioned reuse
- full transparency (no hidden dependencies)
- easy synchronization across repositories

---

## 🔄 CI/CD Usage

This toolkit is used in GitHub Actions pipelines to:

- collect infrastructure metadata
- generate release reports
- consolidate multi-environment states (dev / staging / prod)

👉 Example usage in CI:

```bash
make gcloud-services-list-enabled
```

---

## 🔐 Security & Best Practices

Authentication with `gcloud` can be done in two ways:

1. Via a **user account** (`gcloud auth login`)
2. Via a **Service Account (SA)** (`gcloud auth activate-service-account`)

---

### 🎭 Identity persistence

`gcloud` keeps the last authenticated identity, which may cause errors:

- `invalid_grant`
- `Invalid JWT Signature`
- `403 Permission denied`

#### ✅ Reset authentication:

```bash
make gcloud-auth-reset
```

---

### 🔑 Service Account key limits

- Maximum **10 active keys per Service Account**

#### Useful commands:

```bash
make gcloud-user-iam-sa-keys-list
make gcloud-user-iam-sa-keys-clean-oldest-3
make gcloud-auth-login-sa
```

---

## 📦 Environment configuration

You must define `PROJECT_USER` in your `.env`:

```dotenv
PROJECT_USER=david-berichon
```

This ensures correct Service Account naming.

---

## 🌍 Architecture Philosophy

This repository is part of a **modular infrastructure system**:

- Shared tooling (this repo)
- Environment-specific infrastructure (Terraform)
- Application services (Cloud Run, Firebase, etc.)

👉 This separation enables:

- scalability
- maintainability
- clean CI/CD pipelines

---

## ⚠️ Notes

- This repository does **not contain secrets**
- Sensitive infrastructure data is handled separately (private artifacts, GCS, etc.)
- Public releases are intentionally **filtered for security**

---

## 🧩 Why this matters

This project demonstrates:

- platform engineering mindset
- infrastructure standardization
- production-ready CI/CD design
- multi-environment management on Google Cloud

---
