# Platform releases in platform-gitops (TAE-139, PO decision of 6 December
# 2026): when a pull request adding platform/releases/<YYYY.M.N>.yaml is
# merged, the workflow release-tag.yml tags platform-<YYYY.M.N> on main.
#
# Its job runs in environment "release", which only main may use; the
# environment's secret RELEASE_TAG_KEY is the private half of this deploy key
# (pass taelron/github/release-tag-key), written by Gaetan with gh, never
# through OpenTofu (it would land in the state). Only this key may create
# release tags (rulesets.tf).

resource "github_repository_deploy_key" "release_tags" {
  repository = github_repository.platform["platform-gitops"].name
  title      = "platform release tags (release-tag.yml, environment release)"
  key        = file("${path.module}/keys/platform-gitops-release-tags.pub")
  read_only  = false
}

resource "github_repository_environment" "release" {
  repository          = github_repository.platform["platform-gitops"].name
  environment         = "release"
  prevent_self_review = false
  can_admins_bypass   = false

  deployment_branch_policy {
    protected_branches     = false
    custom_branch_policies = true
  }
}

resource "github_repository_environment_deployment_policy" "release_main" {
  repository     = github_repository.platform["platform-gitops"].name
  environment    = github_repository_environment.release.environment
  branch_pattern = "main"
}
