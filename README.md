# 🚀 Cloud Native DevOps Platform

### Building • Deploying • Automating • Observing

A hands-on Cloud Native DevOps project exploring containerization, Kubernetes, Infrastructure as Code, CI/CD, and observability.

![Docker](https://img.shields.io/badge/Docker-2496ED?style=for-the-badge&logo=docker&logoColor=white)
![Kubernetes](https://img.shields.io/badge/Kubernetes-326CE5?style=for-the-badge&logo=kubernetes&logoColor=white)
![Terraform](https://img.shields.io/badge/Terraform-7B42BC?style=for-the-badge&logo=terraform&logoColor=white)
![GitHub Actions](https://img.shields.io/badge/GitHub_Actions-2088FF?style=for-the-badge&logo=github-actions&logoColor=white)
![OpenTelemetry](https://img.shields.io/badge/OpenTelemetry-000000?style=for-the-badge&logo=opentelemetry&logoColor=white)

---

## 🌟 About the Project

Welcome to my **Cloud Native DevOps Platform**!

This repository is based on the [OpenTelemetry Astronomy Shop Demo](https://github.com/open-telemetry/opentelemetry-demo), an open-source microservices-based distributed application simulating an online shopping platform.

I use this application as a foundation to gain practical experience with modern DevOps practices and cloud-native technologies.

### 🎯 Project Goals

- 🐳 Containerize and manage microservices using Docker.
- 🔗 Orchestrate multi-container applications using Docker Compose.
- ☸️ Deploy and manage applications using Kubernetes.
- 🏗️ Automate infrastructure provisioning using Terraform.
- ⚙️ Explore CI/CD automation with GitHub Actions.
- 📊 Understand application monitoring and distributed tracing.
- 🔍 Practise real-world troubleshooting and deployment workflows.

---

## 🛠️ Technology Stack

| Area | Technologies |
|---|---|
| Containerization | Docker, Docker Compose |
| Container Orchestration | Kubernetes, kind |
| Infrastructure as Code | Terraform |
| CI/CD | GitHub Actions |
| Observability | OpenTelemetry, Grafana, Jaeger, Prometheus |
| Programming Languages | Go, Python, Java, JavaScript, TypeScript, C#, Rust |
| Version Control | Git, GitHub |
| Operating System | Linux |

### Technology Overview

![Technology Stack](https://skillicons.dev/icons?i=docker,kubernetes,terraform,githubactions,git,github,linux,aws,go,python,java,js,ts)

---

## 🏗️ Project Architecture

The project uses a microservices-based architecture inspired by the OpenTelemetry Astronomy Shop Demo.

```text
                  ┌──────────────────────┐
                  │       Frontend       │
                  │    Web Application   │
                  └──────────┬───────────┘
                             │
                  ┌──────────▼───────────┐
                  │    Frontend Proxy    │
                  └──────────┬───────────┘
                             │
           ┌─────────────────┼─────────────────┐
           │                 │                 │
     ┌─────▼─────┐     ┌─────▼─────┐     ┌─────▼──────────┐
     │  Product  │     │   Cart    │     │ Recommendation │
     │  Catalog  │     │  Service  │     │    Service     │
     └───────────┘     └───────────┘     └────────────────┘
           │                 │                 │
           └─────────────────┼─────────────────┘
                             │
                  ┌──────────▼───────────┐
                  │  Other Microservices │
                  │ Payment, Shipping,   │
                  │ Currency, Email etc. │
                  └──────────────────────┘

          Observability : OpenTelemetry
          Monitoring    : Grafana / Prometheus
          Tracing       : Jaeger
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
- Deployed microservices to Kubernetes.
- Practised service discovery and internal communication.
- Troubleshot container and pod deployment issues.

### 🏗️ 3. Terraform

- Used Terraform to manage Kubernetes resources.
- Created Terraform configurations for the kind cluster.
- Practised `terraform init`, `terraform plan`, `terraform apply` and `terraform destroy`.
- Explored Infrastructure as Code workflows.

### ⚙️ 4. CI/CD

- Explored GitHub Actions workflows.
- Worked with repository-based automation.
- Practised managing source code and deployment configurations using Git.

### 📊 5. Observability

- Explored OpenTelemetry instrumentation.
- Worked with distributed tracing concepts.
- Explored Grafana, Jaeger and Prometheus.

---

## 📸 Project Screenshots

Some screenshots documenting my hands-on implementation.

### Docker Images

![Docker Images](screenshots/Docker_images.png)

### Docker Containers

![Docker Containers](screenshots/Docker_containers.png)

### Docker Compose

![Docker Compose](screenshots/arshad_Docker_compose.png)

### Kubernetes Cluster

![Kubernetes kind Cluster](screenshots/kind_cluster_.png)

### Service Connectivity

![Service Connectivity](screenshots/Services_working.png)

---

## 🚀 Getting Started

### 📋 Prerequisites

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

> **Note:** Kubernetes and Terraform configurations are available in their respective directories. Follow the configuration requirements before applying them.

---

## 📁 Repository Structure

```text
cloud-native-devops-platform/
│
├── .github/
│   └── workflows/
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

- Cloud-native application architecture.
- Containerization and container orchestration.
- Infrastructure automation using Terraform.
- Kubernetes deployment and troubleshooting.
- CI/CD pipeline concepts.
- Application observability and distributed tracing.
- Managing and documenting DevOps projects using GitHub.

---

## 🙏 Acknowledgements

A special thanks to the **OpenTelemetry community** and all its contributors for developing and maintaining the original Astronomy Shop Demo.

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