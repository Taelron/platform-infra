# Protected default branch (Versioning and Releases, pattern 10): organization
# rulesets on the default branch of every Taelron repository, with an empty
# bypass list. The PO approves and squash-merges; no agent approves or merges.
#
# The approval that counts is the PO's: code owner review is required, and the
# CODEOWNERS file of every repository names the PO as owner of every path. A
# workflow token may approve pull requests (actions.tf), but it is no code
# owner, so its approval does not satisfy the rule.
#
# Two rulesets, because GitHub applies an exclusion to a whole ruleset, not to
# one of its rules: taelron-docs-site is excluded from the pull request rule
# only (its pages are published to main directly), and keeps the ban on
# force pushes and deletion.

locals {
  # Excluded from the pull request rule, each with its reason in pattern 10.
  review_excluded_repositories = ["taelron-docs-site"]
}

resource "github_organization_ruleset" "default_branch" {
  name        = "default-branch"
  target      = "branch"
  enforcement = "active"

  conditions {
    ref_name {
      include = ["~DEFAULT_BRANCH"]
      exclude = []
    }
    repository_name {
      include = ["~ALL"]
      exclude = []
    }
  }

  rules {
    deletion         = true
    non_fast_forward = true
  }
}

resource "github_organization_ruleset" "default_branch_review" {
  name        = "default-branch-review"
  target      = "branch"
  enforcement = "active"

  conditions {
    ref_name {
      include = ["~DEFAULT_BRANCH"]
      exclude = []
    }
    repository_name {
      include = ["~ALL"]
      exclude = local.review_excluded_repositories
    }
  }

  rules {
    pull_request {
      required_approving_review_count   = 1
      dismiss_stale_reviews_on_push     = true
      require_last_push_approval        = true
      require_code_owner_review         = true
      required_review_thread_resolution = false
      allowed_merge_methods             = ["squash"]
    }
  }
}

# Kargo's stage branches in platform-gitops (GitOps with Argo CD and Kargo,
# pattern 2; TAE-139, 6 December 2026): Kargo writes stage/test and
# stage/demo, Argo CD follows them. Stage branches are storage: never merged,
# never edited by hand.
#
# Two rulesets, because a bypass actor skips a whole ruleset: Kargo may
# create and push stage/*, and no one, Kargo included, may force push or
# delete one.
locals {
  # The GitHub App taelron-kargo, made by hand (README.md, Not managed here),
  # installed on platform-gitops only, Contents read and write.
  kargo_app_id = 6084874
}

resource "github_repository_ruleset" "stage_branches_kargo_only" {
  repository  = github_repository.platform["platform-gitops"].name
  name        = "stage-branches-kargo-only"
  target      = "branch"
  enforcement = "active"

  conditions {
    ref_name {
      include = ["refs/heads/stage/*"]
      exclude = []
    }
  }

  bypass_actors {
    actor_type  = "Integration"
    actor_id    = local.kargo_app_id
    bypass_mode = "always"
  }

  rules {
    creation = true
    update   = true
  }
}

resource "github_repository_ruleset" "stage_branches_no_rewrite" {
  repository  = github_repository.platform["platform-gitops"].name
  name        = "stage-branches-no-rewrite"
  target      = "branch"
  enforcement = "active"

  conditions {
    ref_name {
      include = ["refs/heads/stage/*"]
      exclude = []
    }
  }

  rules {
    deletion         = true
    non_fast_forward = true
  }
}

# Platform release tags in platform-gitops (TAE-139, PO decision of
# 6 December 2026): a tag platform-<YYYY.M.N> is what Kargo's Warehouse
# platform delivers to test, then demo. Only the release deploy key creates
# one (release.tf), from the workflow job in environment release, which runs
# on main only; no one, that key included, moves or deletes one.
#
# Not the GitHub Actions app as bypass: any workflow token, from any branch,
# would then create release tags (a bypass is per actor, never per workflow
# or branch). A DeployKey bypass covers every deploy key of the repository:
# platform-gitops holds this one only.
resource "github_repository_ruleset" "release_tags_create" {
  repository  = github_repository.platform["platform-gitops"].name
  name        = "release-tags-deploy-key-only"
  target      = "tag"
  enforcement = "active"

  conditions {
    ref_name {
      include = ["refs/tags/platform-*"]
      exclude = []
    }
  }

  bypass_actors {
    actor_type  = "DeployKey"
    bypass_mode = "always"
  }

  rules {
    creation = true
  }
}

resource "github_repository_ruleset" "release_tags_immutable" {
  repository  = github_repository.platform["platform-gitops"].name
  name        = "release-tags-immutable"
  target      = "tag"
  enforcement = "active"

  conditions {
    ref_name {
      include = ["refs/tags/platform-*"]
      exclude = []
    }
  }

  rules {
    update           = true
    deletion         = true
    non_fast_forward = true
  }
}
