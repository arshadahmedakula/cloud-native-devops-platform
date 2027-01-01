
resource "kubernetes_deployment_v1" "product_catalog" {

  metadata {
    name      = "product-catalog"
    namespace = kubernetes_namespace_v1.devops.metadata[0].name

    labels = {
      app = "product-catalog"
    }
  }

  spec {
    replicas = 1

    selector {
      match_labels = {
        app = "product-catalog"
      }
    }

    template {
      metadata {
        labels = {
          app = "product-catalog"
        }
      }

      spec {
        enable_service_links = false

        container {
          name  = "product-catalog"
          image = "arshadahmedakula/product-catalog:v1"

          image_pull_policy = "IfNotPresent"

          port {
            container_port = 8088
          }
        }
      }
    }
  }
}

resource "kubernetes_service_v1" "product_catalog" {

  metadata {
    name      = "product-catalog"
    namespace = kubernetes_namespace_v1.devops.metadata[0].name
  }

  spec {
    selector = {
      app = "product-catalog"
    }

    port {
      port        = 8088
      target_port = 8088
    }

    type = "ClusterIP"
  }
}
