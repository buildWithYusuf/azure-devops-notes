# 1️⃣ Connect to Azure
Connect-AzAccount
Select-AzSubscription -SubscriptionId "SubsID"

$rgName = "rg-mcdusprod"
$nsgName = "nsg-mcdusprod01"

$nsg = Get-AzNetworkSecurityGroup -ResourceGroupName $rgName -Name $nsgName

# RDP (Port 3389)
$rdpRule = New-AzNetworkSecurityRuleConfig `
    -Name "Allow-RDP" `
    -Description "Allow RDP from anywhere" `
    -Access Allow `
    -Protocol Tcp `
    -Direction Inbound `
    -Priority 102 `
    -SourceAddressPrefix "*" `
    -SourcePortRange * `
    -DestinationAddressPrefix * `
    -DestinationPortRange 3389


# HTTPS (Port 443)
$httpsRule = New-AzNetworkSecurityRuleConfig `
    -Name "Allow-HTTPS" `
    -Description "Allow HTTPS from anywhere" `
    -Access Allow `
    -Protocol Tcp `
    -Direction Inbound `
    -Priority 104 `
    -SourceAddressPrefix "*" `
    -SourcePortRange * `
    -DestinationAddressPrefix * `
    -DestinationPortRange 443

# 5️⃣ Add all rules to NSG
$nsg.SecurityRules.Add($sshRule)
$nsg.SecurityRules.Add($rdpRule)
$nsg.SecurityRules.Add($httpRule)
$nsg.SecurityRules.Add($httpsRule)

$nsg | Set-AzNetworkSecurityGroup

