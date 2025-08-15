<#
This script creates a simple Locally Redundant Storage Account
#>

$resourceGroupName="staging-grp"
$location = "Australia East"
$storageAccountName="appstoreaccount010101"
$storageAccountKind="StorageV2"
$accountSku="Standard_LRS"

New-AzStorageAccount -ResourceGroupName $resourceGroupName -Name $storageAccountName `
-Location $location -Kind $storageAccountKind -SkuName $accountSku