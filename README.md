Trivy Demo Repository

This repository contains intentionally vulnerable artifacts for Trivy scanning demos:

- a small Node app with outdated dependencies
- a Dockerfile based on an old Node image
- Kubernetes manifests with insecure settings
- a Terraform file with an example insecure S3 bucket
- sample secret files (`.env`, `aws_keys.txt`)
- a GitHub Actions workflow that builds the image and runs Trivy

How to scan locally:

1. Install Trivy (see https://aquasecurity.github.io/trivy/)

2. Scan the repo for IaC/config and secrets:

```
trivy repo .
trivy config ./k8s
trivy secret fs .
```

3. Build and scan the Docker image locally:

```
docker build -t trivy-demo:latest .
trivy image --severity HIGH,CRITICAL trivy-demo:latest
```

To push this repo to GitHub and run the included workflow: create a new repository on GitHub, add this folder as a git repo, push, and GitHub Actions will run on push.

Use this repository responsibly — the secrets are fake, but the misconfigurations are intentionally insecure for demo purposes.
