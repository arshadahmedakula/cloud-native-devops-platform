locals {
  namespace = "devops-microservices"

  common_labels = {
    project     = "devops-project-demo"
    environment = "development"
    managed_by  = "terraform"
  }
}