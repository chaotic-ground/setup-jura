module "repo" {
  source = "git::https://github.com/chaotic-ground/terraform-github-chaotic-repository?ref=v1.0.1"

  name        = "setup-jura"
  description = "GitHub Action that installs Jura, the dependency manager for Amber"
  required_checks = [
    "actionlint",
    "install",
    "latest (macos-latest)",
    "latest (ubuntu-24.04-arm)",
    "latest (ubuntu-latest)",
    "pinned",
    "no-long-comments",
    "repository-only",
    "rumdl",
    "semantic-pull-request",
    "taplo",
    "typos",
    "yamllint",
    "zizmor",
  ]
  github_actions = var.github_actions
}

import {
  id = "setup-jura"
  to = module.repo.github_repository.this
}
import {
  for_each = var.github_actions ? {} : { alerts = 0 }
  id       = "setup-jura"
  to       = module.repo.github_repository_vulnerability_alerts.this[each.value]
}
import {
  id = "setup-jura:30170526"
  to = module.repo.github_repository_ruleset.default
}
