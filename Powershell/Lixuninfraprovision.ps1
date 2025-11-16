# Connect to Azure
Connect-AzAccount
Select-AzSubscription -SubscriptionId "851239d6-05c1-4e8f-b3c3-5ba5b8626766"

# Parameters
# Variables
$rgName = ""
$location = "EastUS"
$vmName = "mcdusprodlnx01"
$vmSize = "Size"   #
$cred = Get-Credential -Message "Enter username & password for Linux VM"

# Get NIC created earlier
$nic = Get-AzNetworkInterface -Name "" -ResourceGroupName $rgName

# Create VM Config
$vmConfig = New-AzVMConfig -VMName $vmName -VMSize $vmSize |
  Set-AzVMOperatingSystem -Linux -ComputerName $vmName -Credential $cred -DisablePasswordAuthentication:$false |
  Set-AzVMSourceImage -PublisherName "Canonical" -Offer "0001-com-ubuntu-server-focal" -Sku "20_04-lts-gen2" -Version "latest" |
  Add-AzVMNetworkInterface -Id $nic.Id

# Create VM
New-AzVM -ResourceGroupName $rgName -Location $location -VM $vmConfig

