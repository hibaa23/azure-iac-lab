\# Manual Deployment — Azure Portal / CLI



This document tracks the \*\*manual\*\* deployment of the architecture, before its Terraform version.

Goal: understand each building block (AZ-104 mindset) and have a concrete comparison point.



\## 0. Prerequisites



```bash

az login

az account show

```



Account used: `hibabensaid43@gmail.com` — \*\*Azure for Students\*\* subscription.



\## 1. Resource Group



```bash

az group create --name azurelab-rg --location swedencentral

```



⚠️ \*\*Error encountered\*\*: the first attempt was in `francecentral`, rejected with:



(RequestDisallowedByAzure) Resource 'azurelab-vnet' was disallowed by Azure:

This policy maintains a set of best available regions where your subscription

can deploy resources...



\*\*Cause\*\*: Azure for Students subscriptions have a policy restricting available regions. `westeurope`, `eastus`, and `northeurope` were also tested and rejected. Only `swedencentral` worked for this account.



⏱️ Time (including region testing): \~20 min



\## 2. Virtual Network + Subnet



```bash

az network vnet create --resource-group azurelab-rg --name azurelab-vnet --address-prefix 10.0.0.0/16 --subnet-name azurelab-subnet --subnet-prefix 10.0.1.0/24

```



Note: on first execution, Azure had to automatically register the `Microsoft.Network` resource provider (message \*"Resource provider not registered, registering for you"\*), which added about 1 minute.



⏱️ Time: \~2 min



\## 3. Network Security Group + SSH/HTTP rules



```bash

az network nsg create --resource-group azurelab-rg --name azurelab-nsg



az network nsg rule create --resource-group azurelab-rg --nsg-name azurelab-nsg --name Allow-SSH --priority 100 --destination-port-ranges 22 --access Allow --protocol Tcp



az network nsg rule create --resource-group azurelab-rg --nsg-name azurelab-nsg --name Allow-HTTP --priority 110 --destination-port-ranges 80 --access Allow --protocol Tcp



az network vnet subnet update --resource-group azurelab-rg --vnet-name azurelab-vnet --name azurelab-subnet --network-security-group azurelab-nsg

```



⏱️ Time: \~5 min

⚠️ Error encountered: none on this step, but watch out for PowerShell breaking line continuation with copy-pasted backticks (`` ` ``) — writing commands on a single line avoids the issue.



\## 4. Linux Virtual Machine



```bash

az vm create --resource-group azurelab-rg --name azurelab-vm --image Ubuntu2204 --vnet-name azurelab-vnet --subnet azurelab-subnet --nsg azurelab-nsg --admin-username azureuser --generate-ssh-keys --size Standard\_B2ats\_v2

```



⚠️ \*\*Error encountered (the longest to resolve)\*\*: `SkuNotAvailable`



Exception Details: (SkuNotAvailable) The requested VM size for resource

'Following SKUs have failed for Capacity Restrictions: Standard\_B1s' is

currently not available in location 'SwedenCentral'.



\*\*Sizes tested in order, all rejected due to temporarily exhausted capacity\*\*:

\- `Standard\_B1s` ❌

\- `Standard\_B2s` ❌

\- `Standard\_B2ms` ❌

\- `Standard\_B1ms` ❌

\- `Standard\_B2ats\_v2` ✅ \*\*(final size used)\*\*



\*\*Cause\*\*: this is not a configuration error — Azure temporarily had no free physical capacity for the classic B-series sizes in that specific datacenter. The `B2ats\_v2` size (newer generation, ARM architecture), being less in demand, had capacity available.



⏱️ Time (including all size attempts): \~30 min

📌 VM public IP obtained: `20.240.46.223`



\## 5. Storage Account



```bash

az storage account create --resource-group azurelab-rg --name azurelabst6533 --sku Standard\_LRS --kind StorageV2

```



⚠️ Error encountered: `SubscriptionNotFound` on the first attempt — resolved by verifying that the `Microsoft.Storage` resource provider was properly registered (`az provider register --namespace Microsoft.Storage`), after which the command worked normally.



⏱️ Time: \~5 min



\## 6. Verification / SSH connection



```bash

az vm show --resource-group azurelab-rg --name azurelab-vm --show-details --query publicIps --output tsv

ssh azureuser@20.240.46.223

```



✅ Connection successful, Ubuntu 22.04.5 LTS confirmed.



\## 7. Cleanup (end of manual lab)



```bash

az group delete --name azurelab-rg --yes --no-wait

```



\## Manual Deployment Summary



| Step                    | Time    | Difficulties / errors |

|--------------------------|---------|------------------------|

| Resource Group           | \~20 min | Region policy (Azure for Students limited to `swedencentral`) |

| VNet + Subnet            | \~2 min  | Automatic registration of the `Microsoft.Network` provider |

| NSG + rules              | \~5 min  | PowerShell syntax (fragile backticks when copy-pasted) |

| Linux VM                 | \~30 min | `SkuNotAvailable` on 4 sizes before finding `B2ats\_v2` |

| Storage Account          | \~5 min  | `Microsoft.Storage` provider not registered initially |

| \*\*Total\*\*                 | \*\*\~1h\*\* | — |



This table serves as the basis for the "Manual vs Terraform" comparison in `README.md`.

