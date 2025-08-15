<#
This script creates resource group in Azure.
#>

$resourceGroupName="staging-grp"
$location = "Australia East"

New-AzResourceGroup -Name $resourceGroupName -Location $location