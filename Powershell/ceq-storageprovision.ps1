Create Storage Account
$storage = New-AzStorageAccount -ResourceGroupName $rgName `
                                -Name $storageAccount `
                                -Location $location `
                                -SkuName "Standard_LRS" `
                                -Kind "StorageV2"
