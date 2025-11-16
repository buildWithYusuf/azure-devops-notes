# Storage account name & resource group
$storageAccount = "storagename"
$rgName         = "rgname"
$containerName  = "container-name"

# Get storage context and create container in one go
$ctx = (Get-AzStorageAccount -ResourceGroupName $rgName -Name $storageAccount).Context
New-AzStorageContainer -Name $containerName -Context $ctx -PublicAccess Off

