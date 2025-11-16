# Prompt for credentials
$cred = Get-Credential -Message "Enter admin credentials for VMs"

# Deployment parameters
$parameters = @{
    adminUsername = $cred.UserName
    adminPassword = $cred.Password
    vmCount       = 3
    location      = "eastus"
}

# Deploy Bicep template
New-AzResourceGroupDeployment `
    -ResourceGroupName "rg-mcdusprod" `
    -TemplateFile "C:\Users\YusufAhsanAnsari\Downloads" `
    -TemplateParameterObject $parameters


