# claude-agents-terraform

A Claude Managed Agents agent, its sandbox environment and a custom skill, declared in Terraform with the official [`anthropics/anthropic`](https://registry.terraform.io/providers/anthropics/anthropic/latest/docs) provider (public beta, tested with 0.1.0).

Walkthrough: [Claude Agents as Terraform: Create, Change and Destroy an Agent With the Official Provider](https://snigdhasambit.com/blog/claude-agents-terraform/)

## What is in it

| Path | What it is |
| --- | --- |
| `versions.tf` | Terraform and provider versions, and the provider block |
| `variables.tf` | Your organization ID, and the deletion protection switch |
| `main.tf` | The skill, the environment and the agent |
| `outputs.tf` | The IDs Terraform created, and the agent's version |
| `skills/pr-description/SKILL.md` | The skill the agent uses: how to write a pull request description |
| `examples/cart.diff` | A small diff with a bug, to send the agent in a test session |

## Run it

You need Terraform 1.11 or later, the [`ant` CLI](https://platform.claude.com/docs/en/cli-sdks-libraries/cli/quickstart) and access to Claude Managed Agents.

```sh
brew install anthropics/tap/ant
ant auth login
export TF_VAR_organization_id=<your organization ID from ant auth status>
terraform init
terraform plan -out=demo.tfplan
terraform apply demo.tfplan
```

Everything is created with deletion protection on. To remove it:

```sh
export TF_VAR_deletion_protection=false
terraform apply
terraform destroy
```

Terraform state holds the system prompt and the skill files in plain text. Keep state somewhere private.
