resource "kubernetes_deployment" "python_app" {
  metadata {
    name      = "python-app"
    namespace = kubernetes_namespace.app_namespace.metadata[0].name
    labels = {
      app = "python-app"
    }
  }

  spec {
    replicas = 1

    selector {
      match_labels = {
        app = "python-app"
      }
    }

    template {
      metadata {
        labels = {
          app = "python-app"
        }
      }

      spec {
        container {
          name  = "python-app"
          image = "crissgerardch18/my-python-app:latest"

          port {
            container_port = 5000
          }
          
          env {
            name  = "REDIS_HOST"
            value = "redis"
          }

          env {
            name  = "REDIS_PORT"
            value = "6379"
          }
        }
      }
    }
  }
}
