# First, create a resource group (if you haven't already)
az group create \
--name az-ai103-foundry-rg \
--location centralusa

# Deploy the Bicep file
az deployment group create \
--resource-group az-ai103-foundry-rg \
--template-file azure-ai-foundry/code/lab5-agentic-rag/resource_deployment.bicep \
--parameters coursePrefix=ap-az-ai1030-foundry

# Get your deployment outputs
az deployment group show \
--resource-group az-ai103-foundry-rg \
--name resource_deployment \
--query properties.outputs