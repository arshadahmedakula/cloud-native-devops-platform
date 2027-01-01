resource "kubernetes_deployment_v1" "ad_service" {

  metadata {
    name      = "ad-service"
    namespace = kubernetes_namespace_v1.devops.metadata[0].name

    labels = {
      app = "ad-service"
    }
  }

  spec {
    replicas = 1

    selector {
      match_labels = {
        app = "ad-service"
      }
    }

    template {
      metadata {
        labels = {
          app = "ad-service"
        }
      }

      spec {
        container {
          name  = "ad-service"
          image = "arshadahmedakula/ad-service:v1"

          image_pull_policy = "IfNotPresent"

          port {
            container_port = 9555
          }
        }
      }
    }
  }
}

resource "kubernetes_service_v1" "ad_service" {

  metadata {
    name      = "ad-service"
    namespace = kubernetes_namespace_v1.devops.metadata[0].name
  }

  spec {
    selector = {
      app = "ad-service"
    }

    port {
      port        = 9555
      target_port = 9555
    }

    type = "ClusterIP"
  }
}
