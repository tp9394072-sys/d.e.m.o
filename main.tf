# 1. Cấu hình Backend lưu State lên Azure Storage Account bạn đã tạo
terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.0"
    }
  }
  backend "azurerm" {
    resource_group_name  = "rg-terraform-state-demo"
    storage_account_name = "stterraformnhom4ok"     
    container_name       = "tfstate"                
    key                  = "terraform.tfstate"
  }
}

provider "azurerm" {
  features {}
}

# 2. Định nghĩa hạ tầng: Tạo một App Service Plan (Gói cấu hình)
resource "azurerm_service_plan" "app_plan" {
  name                = "qtt-demo-service-plan"
  resource_group_name = "rg-terraform-state-demo"
  location            = "Korea Central"             
  os_type             = "Linux"
  sku_name            = "F1"                        
}

# 3. Tạo dịch vụ Web App để demo
resource "azurerm_linux_web_app" "web_app" {
  name                = "qtt-sport-shop-app-demo"   
  resource_group_name = "rg-terraform-state-demo"
  location            = "Korea Central"
  service_plan_id     = azurerm_service_plan.app_plan.id

  site_config {}
}