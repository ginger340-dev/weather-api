# -----------------------------------------------------------------------------
# Azure Container App - Weather API (Node.js)
# -----------------------------------------------------------------------------

resource "azurerm_container_app" "weather_api" {
  name                         = "ca-weather-dev"
  container_app_environment_id = azurerm_container_app_environment.main.id
  resource_group_name          = azurerm_resource_group.rg.name
  revision_mode                = "Single"

  # Vinculación al mismo ACR existente
  registry {
    server               = azurerm_container_registry.acr.login_server
    username             = azurerm_container_registry.acr.admin_username
    password_secret_name = "acr-password"
  }

  secret {
    name  = "acr-password"
    value = azurerm_container_registry.acr.admin_password
  }

  template {
    container {
      name   = "weather-api"
      image  = "${azurerm_container_registry.acr.login_server}/weather-api:latest"
      cpu    = 0.25
      memory = "0.5Gi"
    }
  }

  ingress {
    # 'internal' permite que catalog converse con weatherAPI dentro de la VNet sin salir a Internet
    external_enabled = false
    target_port      = 3000  # Asegúrate de que coincida con el puerto expuesto en el Dockerfile/Node.js
    transport        = "auto"

    traffic_weight {
      percentage      = 100
      latest_revision = true
    }
  }
}