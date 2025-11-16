# Connect to Azure and set context
Connect-AzAccount
Select-AzSubscription -SubscriptionId "851239d6-05c1-4e8f-b3c3"
$context = Get-AzContext

# Define parameters
$location = "eastus"
$rgName = "rg-mcdusprod"

# Create Resource Group
New-AzResourceGroup -Name $rgName -Location $location

# Create Virtual Network and Subnet
$vnet = New-AzVirtualNetwork -ResourceGroupName $rgName `
                             -Name "vn-mcdusprod" `
                             -Location $location `
                             -AddressPrefix "10.0.0.0/16" `
                             -Subnet @(@{Name = "sn-prod01"; AddressPrefix = "10.0.1.0/24"})

# Create Public IP - Standard SKU with Static Allocation (fixes your error)
$pubIP = New-AzPublicIpAddress -ResourceGroupName $rgName `
                               -Name "pip-mcdusprod01" `
                               -Location $location `
                               -AllocationMethod Static `
                               -Sku Standard

# Get subnet reference
$subnet = $vnet.Subnets[0]

# Create Network Interface with correct ResourceGroupName and reference
$nic = New-AzNetworkInterface -ResourceGroupName $rgName `
                              -Name "nic-mcdusprod01" `
                              -Location $location `
                              -SubnetId $subnet.Id `
                              -PublicIpAddressId $pubIP.Id

