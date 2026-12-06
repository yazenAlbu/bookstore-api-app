variable "files" {
  default = [
    "bookstore-api.py",
    "Dockerfile",
    "compose.yaml",
    "requirements.txt",
    ".env.example",
    ".dockerignore"
  ]
}

variable "git-token" {
  type      = string
  sensitive = true
}

variable "git-user-name" {
  default = "yazenAlbu"
}

variable "key-name" {
  default = "linuspass"
}

variable "instance-type" {
  default = "t3.small"
}

variable "ssh_cidr" {
  description = "Operator IPv4 address in /32 CIDR notation for management access."
  type        = string
  validation {
    condition     = can(cidrnetmask(var.ssh_cidr)) && endswith(var.ssh_cidr, "/32")
    error_message = "Enter one IPv4 address with a /32 prefix."
  }
}
