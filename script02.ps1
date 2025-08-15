<#
This script is used to create a virtual network in Azure
#>

$resourceGroupName="staging-grp"
$location = "Australia East"
$networkName="app-network"
$addressPrefix="10.0.0.0/16"

New-AzVirtualNetwork -Name $networkName -ResourceGroupName $resourceGroupName `
-Location $location -AddressPrefix $addressPrefix