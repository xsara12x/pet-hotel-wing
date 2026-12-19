variable "owner" {
  type        = string
  description = "First name of the person running this wing"
}

variable "location" {
  type        = string
  description = "Where in Azure to build the wing"
  default     = "northeurope"
}

variable "wing_name" {
  type        = string
  description = "The name of your wing"
}

variable "guests" {
  type        = list(string)
  description = "The number of pets staying in this wing"
}