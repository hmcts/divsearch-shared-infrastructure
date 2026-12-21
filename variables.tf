variable "product" {
  description = "CFT product name supplied by Jenkins."
  type        = string
  default     = "divsearch"
}

variable "env" {
  description = "CFT target environment supplied by Jenkins."
  type        = string
}

variable "location" {
  description = "Azure region for the product resources."
  type        = string
  default     = "UK South"
}

variable "jenkins_AAD_objectId" {
  description = "Object ID of the Jenkins deployment principal supplied by the common pipeline."
  type        = string
}

variable "common_tags" {
  description = "CFT resource tags supplied by the common pipeline."
  type        = map(string)
}
