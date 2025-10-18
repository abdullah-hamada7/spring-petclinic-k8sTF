resource "kubernetes_persistent_volume_claim" "mysql" {
  metadata {
    name = "mysql-pvc"
  }

  spec {
    access_modes = ["ReadWriteOnce"]

    resources {
      requests = {
        storage = "1Gi"
      }
    }

    storage_class_name = "standard"
  }
}
