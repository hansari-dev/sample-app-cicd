# Sample App CI/CD Pipeline

This repository holds a simple Node.js application with a fully automated CI/CD pipeline using GitHub Actions, Docker, and Kubernetes.

IMPORTANT
1.Replace <your-org> and secret names in the files.
2.Commit & push to GitHub.
3.Configure repository secrets (DOCKERHUB_USERNAME, DOCKERHUB_TOKEN, KUBE_CONFIG_DATA).
4.Ensure DNS or /etc/hosts maps sample-app.local to your cluster’s ingress IP.
5.Watch the Actions tab—your pipeline will build, push, and deploy automatically.

## Contents

- **src/** – Application source code (Node.js)
- **Dockerfile** – Builds a Docker image for the app
- **.github/workflows/ci-cd.yml** – Defines GitHub Actions workflow
- **k8s/** – Kubernetes manifests for Deployment, Service, and Ingress

## Prerequisites

- GitHub repository
- Docker Hub (or other registry) account
- Kubernetes cluster (Minikube, EKS, GKE, AKS, etc.)
- `kubectl` configured to access your cluster

## Pipeline Steps

1. **build** – Install dependencies, run tests
2. **docker-build** – Build and push Docker image to registry
3. **deploy** – Apply Kubernetes manifests to cluster

## Usage

1. **Clone** this repo:
   ```bash
   git clone https://github.com/<your-org>/sample-app-cicd.git
   cd sample-app-cicd