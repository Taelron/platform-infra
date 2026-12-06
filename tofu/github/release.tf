# Platform releases in platform-gitops (TAE-139, PO decisions of 6 December
# 2026): when a pull request adding platform/releases/<YYYY.M.N>.yaml is
# merged, the workflow release-tag.yml tags platform-<YYYY.M.N> on main and
# creates its GitHub Release.
#
# Its job runs in environment "release", which only main may use. The
# environment's secret KARGO_APP_KEY is the private key of the GitHub App
# taelron-kargo (pass taelron/github/kargo-key), written by Gaetan with gh,
# never through OpenTofu (it would land in the state). Only that app may
# create release tags (rulesets.tf).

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
