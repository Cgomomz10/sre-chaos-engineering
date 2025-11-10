#resource "kubernetes_deployment" "python_app" {
 # metadata {
  #  name      = "python-app"
   # namespace = "default"
  #}

  #spec {
   # replicas = 1

    #selector {
     # match_labels = {
      #  app = "python-app"
      #}
    #}

    #template {
     # metadata {
      #  labels = {
       #   app = "python-app"
        #}
      #}
      #spec {
        #container {
          #name  = "python-app"
          #image = "crissgerardch18/my-python-app:latest"
          #image_pull_policy = "Always"
          #env {
            #name  = "REDIS_HOST"
            #value = kubernetes_service.redis.metadata[0].name
          #}
          #env {
            #name  = "REDIS_PORT"
            #value = "6379"
          #}
        #}
      #}
    #}
  #}
#}
