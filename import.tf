import {
  to = azurerm_resource_group.shed
  id = "/subscriptions/6ea0b9a4-f070-4be1-9ed2-d52f0c048c8e/resourceGroups/rg-flying-butterfly-shed"
}

resource "azurerm_resource_group" "shed" {
  name     = "rg-flying-butterfly-shed"
  location = "uaenorth"
  tags = {
    owner = "sara"
    wing  = "Flying Butterfly"
  }
}
