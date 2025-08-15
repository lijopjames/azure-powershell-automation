<#
This script allocates a Public IP address
#>

$resourceGroupName = "staging-grp"
$location = "Australia East"
$publicIpAddressName = "app-ip"


New-AzPublicIpAddress -Name $publicIpAddressName -ResourceGroupName $resourceGroupName -Location $location `
-AllocationMethod Static