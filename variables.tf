variable "organization_id" {
  description = "Your Anthropic organization ID, from Claude Console settings."
  type        = string
}

variable "deletion_protection" {
  description = "Set to false and apply before terraform destroy."
  type        = bool
  default     = true
}
