<#
This script creates an Azure Web App
#>

$resourceGroupName="staging-grp"
$location = "Australia East"
$appServicePlan="webplan1010101"
$appServiceName="webapp10101010"

New-AzAppServicePlan -ResourceGroupName $resourceGroupName -Location $location `
-Name $appServicePlan -Tier "F1"

New-AzWebApp -ResourceGroupName $resourceGroupName -Location $location `
-Name $appServiceName -AppServicePlan $appServicePlan