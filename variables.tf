variable "project_name" {
  description = "Nom court utilisé comme préfixe pour toutes les ressources (lettres/chiffres, sans espace)"
  type        = string
  default     = "azurelab"
}

variable "location" {
  description = "Région Azure de déploiement"
  type        = string
  default     = "Sweden Central"
}

variable "vnet_address_space" {
  description = "Plage d'adresses du VNet"
  type        = string
  default     = "10.0.0.0/16"
}

variable "subnet_address_prefix" {
  description = "Plage d'adresses du subnet"
  type        = string
  default     = "10.0.1.0/24"
}

variable "allowed_ssh_source" {
  description = "Adresse IP (ou plage CIDR) autorisée à se connecter en SSH. Mets ton IP publique, pas '*' en prod."
  type        = string
  default     = "*"
}

variable "vm_size" {
  description = "Taille de la VM (SKU Azure)"
  type        = string
  default     = "Standard_B2ats_v2"
}

variable "admin_username" {
  description = "Nom d'utilisateur admin sur la VM"
  type        = string
  default     = "azureuser"
}

variable "tags" {
  description = "Tags appliqués à toutes les ressources"
  type        = map(string)
  default = {
    project     = "azure-iac-lab"
    environment = "lab"
    managed_by  = "terraform"
  }
}