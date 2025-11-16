# VM Parameters
$location = "eastus"
$rgName   = "rg-mcdusprod"
$vmName   = "vm-mcdusprod01"        
$vmSize   = "Standard_B2s"
$nicName  = "nic-mcdusprod01"       

$cred = Get-Credential -Message "Enter admin credentials for the VM"

# Get NIC
$nic = Get-AzNetworkInterface -ResourceGroupName $rgName -Name $nicName

# Configure VM
$vmConfig = New-AzVMConfig -VMName $vmName -VMSize $vmSize |
    Set-AzVMOperatingSystem -Windows `
        -ComputerName $vmName `
        -Credential $cred `
        -ProvisionVMAgent `
        -EnableAutoUpdate |
    Set-AzVMSourceImage `
        -PublisherName "MicrosoftWindowsServer" `
        -Offer "WindowsServer" `
        -Skus "2019-Datacenter" `
        -Version "latest" |
    Add-AzVMNetworkInterface -Id $nic.Id

# Create VM
New-AzVM -ResourceGroupName $rgName -Location $location -VM $vmConfig

# Check VM Status
Get-AzVM -ResourceGroupName $rgName -Name $vmName -Status
