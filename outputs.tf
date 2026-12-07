output "agent_id" {
  value = anthropic_beta_agent.pr_reviewer.id
}

output "agent_version" {
  value = anthropic_beta_agent.pr_reviewer.version
}

output "environment_id" {
  value = anthropic_beta_environment.review.id
}

output "skill_id" {
  value = anthropic_beta_skill.pr_description.id
}
