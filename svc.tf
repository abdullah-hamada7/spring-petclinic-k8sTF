resource "kubernetes_service" "mysql" {
  metadata {
    name = "mysql"
  }

  spec {
    cluster_ip = "None"
    selector = {
      app = "mysql"
    }

    port {
      port        = 3306
      target_port = 3306
    }
  }
}

resource "kubernetes_service" "petclinic" {
  metadata {
    name = "petclinic"
  }

  spec {
    selector = {
      app = "petclinic"
    }

    port {
      port        = 8080
      target_port = 8080
    }

    type = "NodePort"
  }
}
