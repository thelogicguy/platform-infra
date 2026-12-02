module "identity" {
  source = "../../modules/identity"

  github_owner      = var.github_owner
  github_repository = "platform-infra"
  github_branch     = "main"
}