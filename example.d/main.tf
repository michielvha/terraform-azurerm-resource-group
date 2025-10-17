module "resource_group" {
  source = "../"

  location    = "westeurope"
  environment = "production"
  project     = "protected-app"
  contact     = "app-owner@example.com"
  repo_name   = "platform"
  repo_path   = "terraform/production/protected"

  lock = {
    name       = "prevent-deletion"
    lock_level = "CanNotDelete"
    notes      = "This resource group contains critical production resources"
  }

  role_assignments = [
    {
      role           = "Azure Kubernetes Service RBAC Cluster Admin"
      aad_group_name = "AKS_ADMINS"
    },
    {
      role           = "Storage Account Contributor"
      aad_group_name = "STORAGE_ADMINS"
    }
  ]
}
