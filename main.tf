resource "anthropic_beta_skill" "pr_description" {
  deletion_protection = var.deletion_protection

  dynamic "file" {
    for_each = fileset(path.module, "skills/pr-description/**")
    content {
      path   = trimprefix(file.value, "skills/")
      source = "${path.module}/${file.value}"
    }
  }
}

resource "anthropic_beta_environment" "review" {
  name                = "pr-review"
  description         = "Sandbox for the PR reviewer agent. No network access."
  deletion_protection = var.deletion_protection

  config = {
    cloud = {
      networking = {
        limited = {
          allow_package_managers = false
          allowed_hosts          = []
        }
      }
    }
  }
}

resource "anthropic_beta_agent" "pr_reviewer" {
  name                = "pr-reviewer"
  description         = "Reviews a diff and writes the pull request description."
  deletion_protection = var.deletion_protection

  model = {
    id     = "claude-sonnet-5-5"
    effort = "medium"
  }

  system = "You review code changes. Read the diff, list real bugs with the line they are on, then write the pull request description with the pr-description skill."
  tools  = [{ agent_toolset_20260401 = {} }]
  skills = [{ custom = { skill_id = anthropic_beta_skill.pr_description.id } }]
}
