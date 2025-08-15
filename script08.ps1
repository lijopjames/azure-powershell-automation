<#
This script creates a Network Security Group (NSG) with Custom security rules for inbound HTTP & RDP traffic
#>

$resourceGroupName = "staging-grp"
$location = "Australia East"
$networkSecurityName = "app-nsg"

$nsgRule1 = New-AzNetworkSecurityRuleConfig -Name "Allow-RDP" -Access Allow -Protocol Tcp `
-Direction Inbound -Priority 120 -SourceAddressPrefix Internet -SourcePortRange * `
-DestinationAddressPrefix 10.0.0.0/24 -DestinationPortRange 3389

$nsgRule2 = New-AzNetworkSecurityRuleConfig -Name "Allow-HTTP" -Access Allow -Protocol Tcp `
-Direction Inbound -Priority 130 -SourceAddressPrefix Internet -SourcePortRange * `
-DestinationAddressPrefix 10.0.0.0/24 -DestinationPortRange 80

New-AzNetworkSecurityGroup -Name $networkSecurityName -ResourceGroupName $resourceGroupName `
-Location $location -SecurityRules $nsgRule1,$nsgRule2