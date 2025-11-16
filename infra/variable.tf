variable "location" {
  description = "the azure region in which all the resources will be deployed"
}
variable "resource_group_name" {
  description = "The name of the group in which to create the storage account"
}
variable "storage_account_name" {
  description = "The name of the storage account"
}

variable "source_content" {
  description = "The content of index.html file"
}

variable "index_document" {
  description = " The name of the index_document"
}