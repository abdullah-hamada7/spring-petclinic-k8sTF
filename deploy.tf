resource "kubernetes_deployment" "petclinic" {
  metadata {
    name = "petclinic"
  }

  spec {
    replicas = 1

    selector {
      match_labels = {
        app = "petclinic"
      }
    }

    template {
      metadata {
        labels = {
          app = "petclinic"
        }
      }

      spec {
        init_container {
          name  = "wait-for-mysql"
          image = "busybox:1.36"
          command = ["sh", "-c", "until nc -z mysql 3306; do echo 'waiting for mysql'; sleep 5; done;"]
        }

        container {
          name  = "app"
          image = "docker.io/abdullahhamada7/spring-petclinic:latest"

          env {
            name  = "SPRING_PROFILES_ACTIVE"
            value = "mysql"
          }

          env {
            name  = "SPRING_DATASOURCE_URL"
            value = "jdbc:mysql://mysql:3306/petclinic"
          }

          env {
            name = "SPRING_DATASOURCE_USERNAME"
            value_from {
              secret_key_ref {
                name = kubernetes_secret.demo_db.metadata[0].name
                key  = "username"
              }
            }
          }

          env {
            name = "SPRING_DATASOURCE_PASSWORD"
            value_from {
              secret_key_ref {
                name = kubernetes_secret.demo_db.metadata[0].name
                key  = "password"
              }
            }
          }

          port {
            container_port = 8080
          }
        }
      }
    }
  }
}
