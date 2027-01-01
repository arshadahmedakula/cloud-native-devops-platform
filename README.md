# 🚀 Cloud Native DevOps Platform

\<p align="center">
&#x20; \<img src="[https://opentelemetry.io/img/logos/opentelemetry-logo-nav.png](https://opentelemetry.io/img/logos/opentelemetry-logo-nav.png)" width="75" alt="OpenTelemetry Logo"/>
\</p>

\<h3 align="center">Building • Deploying • Automating • Observing\</h3>

\<p align="center">
&#x20; A hands-on Cloud Native DevOps project exploring containerization, Kubernetes, Infrastructure as Code, CI/CD, and observability.
\</p>

\<p align="center">
&#x20; \<a href="[https://github.com/arshadahmedakula/cloud-native-devops-platform](https://github.com/arshadahmedakula/cloud-native-devops-platform)">
&#x20;   \<img src="[https://img.shields.io/badge/GitHub-Repository-181717?style=for-the-badge&logo=github](https://img.shields.io/badge/GitHub-Repository-181717?style=for-the-badge\&logo=github)" alt="GitHub Repository"/>
&#x20; \</a>
&#x20; \<img src="[https://img.shields.io/badge/Docker-2496ED?style=for-the-badge&logo=docker&logoColor=white](https://img.shields.io/badge/Docker-2496ED?style=for-the-badge\&logo=docker\&logoColor=white)" alt="Docker"/>
&#x20; \<img src="[https://img.shields.io/badge/Kubernetes-326CE5?style=for-the-badge&logo=kubernetes&logoColor=white](https://img.shields.io/badge/Kubernetes-326CE5?style=for-the-badge\&logo=kubernetes\&logoColor=white)" alt="Kubernetes"/>
&#x20; \<img src="[https://img.shields.io/badge/Terraform-7B42BC?style=for-the-badge&logo=terraform&logoColor=white](https://img.shields.io/badge/Terraform-7B42BC?style=for-the-badge\&logo=terraform\&logoColor=white)" alt="Terraform"/>
&#x20; \<img src="[https://img.shields.io/badge/GitHub_Actions-2088FF?style=for-the-badge&logo=github-actions&logoColor=white](https://img.shields.io/badge/GitHub_Actions-2088FF?style=for-the-badge\&logo=github-actions\&logoColor=white)" alt="GitHub Actions"/>
&#x20; \<img src="[https://img.shields.io/badge/OpenTelemetry-000000?style=for-the-badge&logo=opentelemetry&logoColor=white](https://img.shields.io/badge/OpenTelemetry-000000?style=for-the-badge\&logo=opentelemetry\&logoColor=white)" alt="OpenTelemetry"/>
\</p>

---

## 🌟 About The Project

Welcome to my **Cloud Native DevOps Platform**!

This repository is based on the [OpenTelemetry Astronomy Shop Demo](https://github.com/open-telemetry/opentelemetry-demo), a microservices-based distributed application simulating an online shopping platform.

I use this application as a foundation to gain hands-on experience with modern DevOps practices and cloud-native technologies.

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

\<p align="center">
&#x20; \<img src="[https://skillicons.dev/icons?i=docker,kubernetes,terraform,githubactions,git,github,linux,aws,go,python,java,js,ts](https://skillicons.dev/icons?i=docker,kubernetes,terraform,githubactions,git,github,linux,aws,go,python,java,js,ts)" alt="Technology stack icons"/>
\</p>

| Area                    | Technologies                                       |
| ----------------------- | -------------------------------------------------- |
| Containerization        | Docker, Docker Compose                             |
| Container Orchestration | Kubernetes, kind                                   |
| Infrastructure as Code  | Terraform                                          |
| CI/CD                   | GitHub Actions                                     |
| Observability           | OpenTelemetry, Grafana, Jaeger, Prometheus         |
| Programming             | Go, Python, Java, JavaScript, TypeScript, C#, Rust |
| Version Control         | Git, GitHub                                        |

---

## 🏗️ Project Architecture

The project uses a microservices-based architecture inspired by the OpenTelemetry Astronomy Shop.

```text
                 ┌──────────────────────┐
                 │      Frontend        │
                 │    Web Application   │
                 └──────────┬───────────┘
                            │
                 ┌──────────▼───────────┐
                 │    Frontend Proxy    │
                 └──────────┬───────────┘
                            │
          ┌─────────────────┼─────────────────┐
          │                 │                 │
    ┌─────▼─────┐     ┌─────▼─────┐     ┌─────▼─────┐
    │ Product   │     │   Cart    │     │Recommendation│
    │ Catalog   │     │ Service   │     │   Service  │
    └───────────┘     └───────────┘     └────────────┘
          │                 │                 │
          └─────────────────┼─────────────────┘
                            │
                 ┌──────────▼───────────┐
                 │   Other Microservices│
                 │ Payment, Shipping,   │
                 │ Currency, Email, etc.│
                 └──────────────────────┘

          Observability: OpenTelemetry
          Monitoring: Grafana / Prometheus
          Tracing: Jaeger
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
- Practised `terraform init`, `plan`, `apply`, and `destroy`.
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

Here are some screenshots documenting my hands-on implementation.

\<p align="center">
&#x20; \<img src="screenshots/Docker_images.png" width="48%" alt="Docker Images"/>
&#x20; \<img src="screenshots/Docker_containers.png" width="48%" alt="Docker Containers"/>
\</p>

\<p align="center">
&#x20; \<img src="screenshots/arshad_Docker_compose.png" width="48%" alt="Docker Compose"/>
&#x20; \<img src="screenshots/kind_cluster\_.png" width="48%" alt="Kubernetes kind cluster"/>
\</p>

\<p align="center">
&#x20; \<img src="screenshots/Services_working.png" width="75%" alt="Service connectivity verification"/>
\</p>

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

### 1️⃣ Clone the Repository

```bash
git clone https://github.com/arshadahmedakula/cloud-native-devops-platform.git

cd cloud-native-devops-platform
```

### 2️⃣ Start the Docker Compose Environment

```bash
docker compose -f arshad-compose.yml up -d
```

### 3️⃣ Verify Running Containers

```bash
docker ps
```

### 4️⃣ Stop the Environment

```bash
docker compose -f arshad-compose.yml down
```

> 💡 Kubernetes and Terraform configurations are available in their respective directories. Follow the configuration requirements before applying them.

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

🔗 **Original Project:** [open-telemetry/opentelemetry-demo](https://github.com/open-telemetry/opentelemetry-demo)

📚 **Official Documentation:** [OpenTelemetry Demo Documentation](https://opentelemetry.io/docs/demo/)

---

## 👨‍💻 Author

\<p align="center">   \<img src="[https://img.shields.io/badge/Cloud%20Native-DevOps%20Enthusiast-326CE5?style=for-the-badge](https://img.shields.io/badge/Cloud%20Native-DevOps%20Enthusiast-326CE5?style=for-the-badge)" alt="Cloud Native DevOps"/> \</p>

\<h3 align="center">Arshad Ahmed\</h3>

\<p align="center">
&#x20; \<a href="[https://github.com/arshadahmedakula](https://github.com/arshadahmedakula)">
&#x20;   \<img src="[https://img.shields.io/badge/GitHub-Arshad%20Ahmed-181717?style=for-the-badge&logo=github](https://img.shields.io/badge/GitHub-Arshad%20Ahmed-181717?style=for-the-badge\&logo=github)" alt="GitHub Profile"/>
&#x20; \</a>
\</p>

\<p align="center">
&#x20; ⭐ If you find this project useful, feel free to explore and learn from it!
\</p>

---

\<p align="center">
&#x20; \<b>Built with curiosity, hands-on practice, and a passion for Cloud Native DevOps.\</b>
\</p>
