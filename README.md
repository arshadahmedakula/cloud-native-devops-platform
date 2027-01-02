

# 🚀 Cloud Native DevOps Platform

### Building • Deploying • Automating • Observing

A hands-on Cloud Native DevOps project focused on containerization, Kubernetes orchestration, Infrastructure as Code, CI/CD automation, GitOps, and observability.

![Docker](https://img.shields.io/badge/Docker-2496ED?style=for-the-badge&logo=docker&logoColor=white)
![Kubernetes](https://img.shields.io/badge/Kubernetes-326CE5?style=for-the-badge&logo=kubernetes&logoColor=white)
![Terraform](https://img.shields.io/badge/Terraform-7B42BC?style=for-the-badge&logo=terraform&logoColor=white)
![GitHub Actions](https://img.shields.io/badge/GitHub_Actions-2088FF?style=for-the-badge&logo=github-actions&logoColor=white)
![Argo CD](https://img.shields.io/badge/Argo_CD-EF7B4D?style=for-the-badge&logo=argo&logoColor=white)
![OpenTelemetry](https://img.shields.io/badge/OpenTelemetry-000000?style=for-the-badge&logo=opentelemetry&logoColor=white)

---

## 🌟 About the Project

This repository is based on the [OpenTelemetry Astronomy Shop Demo](https://github.com/open-telemetry/opentelemetry-demo), an open-source microservices application simulating an online shopping platform.

The application is used as a foundation to gain practical experience with modern DevOps and cloud-native engineering practices.

### 🎯 Project Goals

- Containerize microservices using Docker.
- Manage multi-container applications using Docker Compose.
- Deploy and manage applications using Kubernetes.
- Automate Kubernetes resource management using Terraform.
- Implement CI automation using GitHub Actions.
- Build and publish Docker images to Docker Hub.
- Automate Kubernetes manifest image updates through pull requests.
- Implement GitOps-based deployment management using Argo CD.
- Explore application observability and distributed tracing.

---

## 🛠️ Technology Stack

| Area | Technologies |
|---|---|
| Containerization | Docker, Docker Compose |
| Container Orchestration | Kubernetes, kind |
| Infrastructure as Code | Terraform |
| CI/CD | GitHub Actions |
| Container Registry | Docker Hub |
| GitOps | Argo CD |
| Observability | OpenTelemetry, Grafana, Jaeger, Prometheus |
| Programming Languages | Go, Python, Java, JavaScript, TypeScript, C#, Rust |
| Version Control | Git, GitHub |
| Operating System | Linux |

---

## 🏗️ Project Architecture

The project uses a microservices-based architecture inspired by the OpenTelemetry Astronomy Shop Demo.

```text
                   Developer
                       |
                       v
                 GitHub Repository
                       |
                       v
                Pull Request to main
                       |
                       v
              GitHub Actions CI Pipeline
                       |
          +------------+------------+
          |            |            |
          v            v            v
       Go Build      Unit Tests   Code Quality
          |            |            |
          +------------+------------+
                       |
                       v
                Docker Build
                       |
                       v
                 Docker Hub
                       |
                       v
          Automated Kubernetes Manifest
                 Update Pull Request
                       |
                       v
              Merge Manifest PR
                       |
                       v
                 GitHub main
                       |
                       v
                    Argo CD
                       |
                       v
              Kubernetes KIND Cluster
                       |
                       v
               Application Deployment
```

---

## ⚡ DevOps Implementations

### 🐳 1. Docker & Docker Compose

- Built container images for application microservices.
- Worked with multi-stage Dockerfiles.
- Created and used Docker Compose configurations.
- Practised container lifecycle management.
- Explored Docker networking and service communication.

### ☸️ 2. Kubernetes & kind

- Created a local Kubernetes cluster using kind.
- Worked with Pods, Deployments, Services and Namespaces.
- Deployed application microservices to Kubernetes.
- Practised Kubernetes service discovery and internal communication.
- Troubleshot container and pod deployment issues.

### 🏗️ 3. Terraform

- Used Terraform to manage Kubernetes resources.
- Created Terraform configurations for the kind cluster.
- Practised `terraform init`, `terraform plan`, `terraform apply` and `terraform destroy`.
- Explored Infrastructure as Code workflows.

### ⚙️ 4. CI Pipeline — GitHub Actions

Implemented a GitHub Actions workflow for the Product Catalog service.

The workflow is triggered by pull requests targeting the `main` branch.

**Pipeline stages:**

1. **Build:** Sets up Go, downloads dependencies and builds the Product Catalog service.
2. **Testing:** Runs Go tests.
3. **Code Quality:** Runs golangci-lint.
4. **Docker Build:** Builds a multi-platform Docker image for AMD64 and ARM64.
5. **Docker Hub Publishing:** Pushes the generated image to Docker Hub.
6. **Kubernetes Manifest Update:** Updates the image tag in the Kubernetes deployment manifest.
7. **Automated Pull Request:** Creates a pull request containing the updated Kubernetes manifest.

The manifest update is reviewed and merged into `main` before Argo CD picks up the change from the Git repository.

### 🔄 5. GitOps — Argo CD

Implemented Argo CD to manage Kubernetes application deployments using Git as the desired-state source.

**Implementation:**

- Installed Argo CD in the Kubernetes cluster using Helm.
- Checked the Argo CD Kubernetes services.
- Changed the Argo CD server Service type to `LoadBalancer` to access its interface.
- Accessed the Argo CD web interface.
- Configured an Argo CD Application using the Git repository and Kubernetes manifest path.
- Connected the Product Catalog Kubernetes deployment to the GitOps workflow.
- Verified that the updated image reference was reflected in the Kubernetes deployment configuration.

Argo CD provides visibility into the application deployment and helps reconcile the Kubernetes cluster with the configuration stored in Git.



### 🔄 End-to-End CI/CD Workflow

This project implements a CI/CD workflow using **GitHub Actions and Argo CD**.

```text
Developer
   |
   | Push code / Create Pull Request
   v
GitHub Repository
   |
   v
GitHub Actions - CI
   |
   ├── Build Go application
   ├── Run unit tests
   ├── Run code quality checks
   └── Build multi-platform Docker image
             |
             v
       Docker Hub
             |
             v
  Update Kubernetes image tag
             |
             v
  Automated Manifest Update PR
             |
             v
       GitHub main branch
             |
             v
          Argo CD
             |
             | Detect Git changes
             | Synchronize resources
             v
      KIND Kubernetes Cluster
             |
             v
     Product Catalog Deployment
```



### 📊 6. Observability

- Explored OpenTelemetry instrumentation.
- Worked with distributed tracing concepts.
- Explored Grafana, Jaeger and Prometheus.

---

## 📸 Project Screenshots

Screenshots documenting the hands-on implementation are available below.

### 🐳 Docker & Docker Compose

**Docker Images**

![Docker Images](screenshots/Docker_images.png)

**Docker Containers**

![Docker Containers](screenshots/Docker_containers.png)

**Docker Compose**

![Docker Compose](screenshots/arshad_Docker_compose.png)

**Docker Hub**

![Docker Hub](screenshots/Docker_HUB.png)

### ☸️ Kubernetes & kind

**Kubernetes Cluster**

![Kubernetes Cluster](screenshots/kind_cluster_.png)

**Service Connectivity**

![Service Connectivity](screenshots/Services_working.png)

**Network Check**

![Network Check](screenshots/Nertwork%20check.png)

### ⚙️ GitHub Actions CI Pipeline

**Pipeline Execution**

![Running Pipeline](screenshots/running%20pipeline.png)

**CI Error Investigation**

![CI Error](screenshots/error_faced_CI.png)

**Pull Request**

![Pull Request](screenshots/pull_request.png)

**Automated Commit**

![Automated Commit](screenshots/commit_bot.png)

**Merged Pull Request**

![Merged Pull Request](screenshots/merged_PR.png)

**Updated Kubernetes Image**

![Updated Kubernetes Image](screenshots/Updated_image-in-k8s.png)

**GitHub Actions Runner**

![GitHub Actions Runner](screenshots/CD_workflow_runners.png)

### 🔄 Argo CD — Installation and Configuration

**Argo CD Documentation**

![Argo CD Documentation](screenshots/ArgoCD_document.png)

**Argo CD Installation**

![Argo CD Installation](screenshots/ArgoCD_install.png)

**Argo CD Additional Setup**

![Argo CD Additional Setup](screenshots/Screenshot%202027-01-02%20at%204.32.29%E2%80%AFPM.png)

### 🌐 Argo CD — Service and LoadBalancer Configuration

**Checking Argo CD Services**

![Checking Argo CD Services](screenshots/check_argoCD_svc.png)

**Editing Argo CD Service Type**

![Editing Argo CD Service Type](screenshots/edit_argoCD_svc_type.png)

**Argo CD LoadBalancer Service**

![Argo CD LoadBalancer](screenshots/argoCD_LB.png)

**Updated Service Type**

![Updated Service Type](screenshots/argoCD_type_changed.png)

**Argo CD LoadBalancer Access**

![Argo CD LoadBalancer Page](screenshots/argoCD_LB_page.png)

### 🔐 Argo CD — Credentials and Configuration

![Argo CD Secrets File](screenshots/argoCD_secrets_file.png)

![Viewing Argo CD Secrets](screenshots/to_see_argoCD_secrets.png)

![Opening Argo CD Secrets](screenshots/to_open_argoCD_secrets.png)

![Argo CD Credentials](screenshots/argoCD_credentials.png)

### 🚀 Argo CD — Application Setup

**Setup Step 1**

![Argo CD Setup 1](screenshots/argoCD_setup1.png)

**Setup Step 2**

![Argo CD Setup 2](screenshots/argoCD_setup2.png)

**Setup Step 3**

![Argo CD Setup 3](screenshots/argoCD_setup3.png)

**Setup Step 4**

![Argo CD Setup 4](screenshots/argoCD_setup4.png)

**Setup Step 5 — Application Creation**

![Argo CD Setup Step 5](screenshots/argoCD_setp5_create.png)

**Setup Step 6**

![Argo CD Setup 6](screenshots/argoCD_setup6.png)

**Setup Step 7**

![Argo CD Setup 7](screenshots/argoCD_setup7.png)

**Setup Step 8**

![Argo CD Setup 8](screenshots/argoCD_setup8.png)

---

## 🚀 Getting Started

### Prerequisites

Make sure you have the following tools installed:

- [Docker](https://www.docker.com/)
- [Docker Compose](https://docs.docker.com/compose/)
- [kubectl](https://kubernetes.io/docs/tasks/tools/)
- [kind](https://kind.sigs.k8s.io/)
- [Terraform](https://developer.hashicorp.com/terraform/install)
- [Git](https://git-scm.com/)

### 1. Clone the Repository

```bash
git clone https://github.com/arshadahmedakula/cloud-native-devops-platform.git

cd cloud-native-devops-platform
```

### 2. Start the Docker Compose Environment

```bash
docker compose -f arshad-compose.yml up -d
```

### 3. Verify Running Containers

```bash
docker ps
```

### 4. Stop the Environment

```bash
docker compose -f arshad-compose.yml down
```

> **Note:** Kubernetes, Terraform, CI and GitOps configurations are available in their respective directories. Review the configuration and prerequisites before applying them.

---

## 📁 Repository Structure

```text
cloud-native-devops-platform/
│
├── .github/
│   └── workflows/
│       └── product-catalog_ci.yaml
│
├── docs/
│   └── archived-workflows/
│       └── product-catalog_cd.yaml
│
├── kubernetes/
│   └── Kubernetes manifests
│
├── screenshots/
│   └── Implementation screenshots
│
├── src/
│   └── Application microservices
│
├── terraform/
│   └── kind/
│       └── Terraform configurations
│
├── test/
│   └── Integration and trace tests
│
├── docker-compose.yml
├── arshad-compose.yml
├── README.md
└── LICENSE
```

---

## 🎓 Key Learning Outcomes

Through this project, I am gaining practical experience in:

- Containerizing applications using Docker.
- Managing multi-container applications using Docker Compose.
- Deploying and troubleshooting Kubernetes workloads.
- Managing infrastructure through Terraform.
- Building CI pipelines using GitHub Actions.
- Publishing container images to Docker Hub.
- Automating Kubernetes manifest updates.
- Implementing GitOps workflows using Argo CD.
- Understanding cloud-native application architecture.
- Managing and documenting DevOps projects using GitHub.

---

## 🙏 Acknowledgements

A special thanks to the **OpenTelemetry community** and its contributors for developing and maintaining the original Astronomy Shop Demo.

This repository builds upon their open-source application and retains the applicable original license and attribution.

- **Original Project:** [open-telemetry/opentelemetry-demo](https://github.com/open-telemetry/opentelemetry-demo)
- **Official Documentation:** [OpenTelemetry Demo Documentation](https://opentelemetry.io/docs/demo/)

---

## 👨‍💻 Author

### Arshad Ahmed

[![GitHub](https://img.shields.io/badge/GitHub-Arshad%20Ahmed-181717?style=for-the-badge&logo=github)](https://github.com/arshadahmedakula)

[View My GitHub Profile](https://github.com/arshadahmedakula)

---

⭐ If you find this project useful, feel free to explore and learn from it!

**Built with curiosity, hands-on practice, and a passion for Cloud Native DevOps.**

