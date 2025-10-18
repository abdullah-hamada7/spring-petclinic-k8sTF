resource "kubernetes_secret" "demo_db" {
  metadata {
    name = "demo-db"
  }

  type = "Opaque"

  data = {
    username = "petclinic"
    password = "petclinic"
  }
}
