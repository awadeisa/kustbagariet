resource storageAccount 'Microsoft.Storage/storageAccounts@2023-05-01' = {
  name: 'awdbicepstg'
  location: 'Sweden Central'
  sku: {
    name: 'Standard_LRS'
  }
  kind: 'StorageV2'
  properties: {
    accessTier: 'Hot'
  }
}

resource appServicePlan 'Microsoft.Web/serverfarms@2024-04-01' = {
  name: 'webshopenpln'
  location: 'Sweden Central'
  sku: {
    name: 'S1'
  }
}

resource appServiceApp 'Microsoft.Web/sites@2024-04-01' = {
  name: 'webshopen-1'
  location: 'Sweden Central'
  properties: {
    serverFarmId: appServicePlan.id
    httpsOnly: true
  }
}