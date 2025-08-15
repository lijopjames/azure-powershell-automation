<#
This script creates a VM (Windows Server 2022 Datacenter) with availability sets & other supporting resources 
like Vnet, SubNet, Public IP Address, Network Interface, NSG etc.
#>

$resourceGroupName = "staging-grp"
$networkName = "app-network"
$subnetName = "SubnetA"
$subnetAddressPrefix = "10.0.0.0/24"
$addressPrefix="10.0.0.0/16"
$location = "Australia East"

$subnet = New-AzVirtualNetworkSubnetConfig -Name $subnetName -AddressPrefix $subnetAddressPrefix

New-AzVirtualNetwork -Name $networkName -ResourceGroupName $resourceGroupName `
-Location $location -AddressPrefix $addressPrefix -Subnet $subnet

$publicIpAddressName = "app-ip"

$publicAddress = New-AzPublicIpAddress -Name $publicIpAddressName -ResourceGroupName $resourceGroupName -Location $location `
-AllocationMethod Static

$networkInterfaceName  = "app-interface"

$VirtualNetwork = Get-AzVirtualNetwork -Name $networkName -ResourceGroupName $resourceGroupName

$subnet = Get-AzVirtualNetworkSubnetConfig -VirtualNetwork $VirtualNetwork -Name $subnetName

$networkInterface = New-AzNetworkInterface -Name $networkInterfaceName -ResourceGroupName $resourceGroupName `
-Location $location -SubnetId $subnet.Id -IpConfigurationName "IpConfig"

$ipConfig = Get-AzNetworkInterfaceIpConfig -NetworkInterface $networkInterface
$networkInterface | Set-AzNetworkInterfaceIpConfig -PublicIpAddressId $publicAddress.Id -Name $ipConfig.Name
$networkInterface | Set-AzNetworkInterface

$networkSecurityName = "app-nsg"

$nsgRule1 = New-AzNetworkSecurityRuleConfig -Name "Allow-RDP" -Access Allow -Protocol Tcp `
-Direction Inbound -Priority 120 -SourceAddressPrefix Internet -SourcePortRange * `
-DestinationAddressPrefix 10.0.0.0/24 -DestinationPortRange 3389

$nsgRule2 = New-AzNetworkSecurityRuleConfig -Name "Allow-HTTP" -Access Allow -Protocol Tcp `
-Direction Inbound -Priority 130 -SourceAddressPrefix Internet -SourcePortRange * `
-DestinationAddressPrefix 10.0.0.0/24 -DestinationPortRange 80

$networkSecurityGroup = New-AzNetworkSecurityGroup -Name $networkSecurityName -ResourceGroupName $resourceGroupName `
-Location $location -SecurityRules $nsgRule1,$nsgRule2

Set-AzVirtualNetworkSubnetConfig -Name $subnetName -VirtualNetwork $VirtualNetwork `
-NetworkSecurityGroup $networkSecurityGroup -AddressPrefix $subnetAddressPrefix

$VirtualNetwork | Set-AzVirtualNetwork

$availabilitySetName="app-set"
$availabilitySet = New-AzAvailabilitySet -Location $location -ResourceGroupName $resourceGroupName `
-Name $availabilitySetName -Sku aligned `
-PlatformFaultDomainCount 2 -PlatformUpdateDomainCount 5


$vmName="appvm"
$vmSize="Standard_B2s"

$vmConfig=New-AzVMConfig -Name $vmName -VMSize $vmSize -AvailabilitySetId $availabilitySet.Id
$Credential=Get-Credential

Set-AzVMOperatingSystem -VM $vmConfig -Credential $Credential -Windows -ComputerName $vmName

Set-AzVMSourceImage -VM $vmConfig -PublisherName "MicrosoftWindowsServer" `
-Offer "WindowsServer" -Skus "2022-Datacenter" -Version "latest"

$networkInterfaceName="app-interface"
$networkInterface=Get-AzNetworkInterface -Name $networkInterfaceName -ResourceGroupName $resourceGroupName

$vm=Add-AzVMNetworkInterface -VM $vmConfig -Id $networkInterface.Id

New-AzVM -ResourceGroupName $resourceGroupName -Location $location -VM $vm
