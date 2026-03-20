provider "kubernetes" {
  config_path = "C:/Users/manir/.kube/config"
}

# Namespace (updated version)
resource "kubernetes_namespace_v1" "example" {
  metadata {
    name = "btech-namespace"
  }
}

# MongoDB Deployment (better than pod)
resource "kubernetes_deployment_v1" "mongodb" {
  metadata {
    name      = "mongodb-deployment"
    namespace = kubernetes_namespace_v1.example.metadata[0].name
    labels = {
      app = "mongodb"
    }
  }

  spec {
    replicas = 1

    selector {
      match_labels = {
        app = "mongodb"
      }
    }

    template {
      metadata {
        labels = {
          app = "mongodb"
        }
      }

      spec {
        container {
          name  = "mongodb-container"
          image = "mongo:6.0"

          port {
            container_port = 27017
          }
        }
      }
    }
  }
}