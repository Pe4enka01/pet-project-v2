variable "project_name" {
  description = "Name of the project, used in resource naming"
  type        = string
  default     = "pet-project"
}

variable "location" {
  description = "Azure region to deploy resources"
  type        = string
  default     = "westeurope"
}

variable "environment" {
  description = "Deployment environment: dev, staging, or prod"
  type        = string
  validation {
    condition     = contains(["dev", "staging", "prod"], var.environment)
    error_message = "Environment must be one of: dev, staging, prod."
  }
}

variable "github_owner" {
  description = "Your GitHub username (used to pull image from GHCR)"
  type        = string
}

variable "image_name" {
  description = "Docker image name in GHCR"
  type        = string
  default     = "pet-project-app"
}

variable "image_tag" {
  description = "Docker image tag to deploy (set by CI/CD via TF_VAR_image_tag)"
  type        = string
  default     = "latest"
}
