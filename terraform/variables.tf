variable "project" {
  type    = string
  default = "tr-study01"
}

variable "environment" {
  type    = string
  default = "lab"
}

variable "region" {
  type    = string
  default = "eu-west-3" # Europe (Paris)
}

variable "vpc_cidr" {
  type    = string
  default = "10.0.0.0/16"
}

# Two Availability Zones are enough to survive the loss of one (R4).
variable "azs" {
  type    = list(string)
  default = ["eu-west-3a", "eu-west-3b"]
}

# Cost-optimised variant: one NAT gateway instead of one per AZ (see study, section 5.2).
variable "single_nat_gateway" {
  type    = bool
  default = false
}

variable "instance_type" {
  type    = string
  default = "t3.medium"
}

variable "asg_min" {
  type    = number
  default = 2
}

variable "asg_max" {
  type    = number
  default = 6
}

variable "cpu_target" {
  description = "Average CPU utilisation (%) the Auto Scaling group tries to keep."
  type        = number
  default     = 50
}

variable "db_instance_class" {
  type    = string
  default = "db.t4g.micro"
}

variable "acm_certificate_arn" {
  description = "ACM certificate for the HTTPS listener. Leave empty for an HTTP-only lab run."
  type        = string
  default     = ""
}
