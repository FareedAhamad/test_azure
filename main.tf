terraform {
  required_providers {
    azuread = {
      source  = "hashicorp/azuread"
      version = "~> 2.0"
    }
  }
}

provider "azuread" {
  # You can authenticate using environment variables or a service principal
}

resource "azuread_user" "example" {
  user_principal_name = "john.doe@ahamadfareed20outlook.onmicrosoft.com"
  display_name        = "John Doe"
  mail_nickname       = "johndoe"
  password            = "P@ssword1234!"
  force_password_change = false
  account_enabled     = true
}
