
resource "kubernetes_deployment_v1" "recommendation" {

  metadata {
    name      = "recommendation"
    namespace = kubernetes_namespace_v1.devops.metadata[0].name

    labels = {
      app = "recommendation"
    }
  }

  spec {
    replicas = 1

    selector {
      match_labels = {
        app = "recommendation"
      }
    }

    template {
      metadata {
        labels = {
          app = "recommendation"
        }
      }

      spec {
        enable_service_links = false

        container {
          name  = "recommendation"
          image = "arshadahmedakula/recommendation:v1"

          image_pull_policy = "IfNotPresent"

          port {
            container_port = 1010
          }
        }
      }
    }
  }
}

resource "kubernetes_service_v1" "recommendation" {

  metadata {
    name      = "recommendation"
    namespace = kubernetes_namespace_v1.devops.metadata[0].name
  }

  spec {
    selector = {
      app = "recommendation"
    }

    port {
      port        = 1010
      target_port = 1010
    }

    type = "ClusterIP"
  }
}
