module "identity" {
  source = "../../modules/identity"

  github_owner         = var.github_owner
  github_owner_id      = "107140254"
  github_repository    = "platform-infra"
  github_repository_id = "1479358696"
  github_branch        = "main"
}