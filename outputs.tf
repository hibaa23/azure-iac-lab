output "resource_group_name" {
  description = "Nom du resource group créé"
  value       = azurerm_resource_group.rg.name
}

output "vm_public_ip" {
  description = "Adresse IP publique de la VM"
  value       = azurerm_public_ip.public_ip.ip_address
}

output "vm_name" {
  description = "Nom de la VM"
  value       = azurerm_linux_virtual_machine.vm.name
}

output "storage_account_name" {
  description = "Nom du storage account"
  value       = azurerm_storage_account.storage.name
}

output "ssh_connection_command" {
  description = "Commande pour se connecter en SSH à la VM"
  value       = "ssh -i ${var.project_name}-ssh-key.pem ${var.admin_username}@${azurerm_public_ip.public_ip.ip_address}"
}

output "ssh_private_key_path" {
  description = "Chemin local du fichier de clé privée générée (NE PAS commiter sur GitHub !)"
  value       = local_file.private_key.filename
}