resource "kubernetes_namespace_v1" "devops" {

  metadata {
    name = local.namespace

    labels = local.common_labels
  }
}