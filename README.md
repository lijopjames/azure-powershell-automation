# Azure PowerShell Automation Scripts

This repository contains a collection of PowerShell automation scripts for provisioning and managing Microsoft Azure resources using the **Az PowerShell module**.

The goal of this repo is to demonstrate **real-world Infrastructure as Code (IaC)** skills with a focus on Azure administration and automation.  
Prepared as part of my **AZ-104: Microsoft Azure Administrator** certification preparation.

## 📜 Scripts Included

| Script     | Description                                                                    |
| ---------- | ------------------------------------------------------------------------------ |
| `script01` | Creates a new Resource Group in Azure                                          |
| `script02` | Creates a Virtual Network in Azure                                             |
| `script03` | Fetches details of an existing Azure Virtual Network                           |
| `script04` | Creates a Subnet within the given VNet                                         |
| `script05` | Creates a Virtual Network and Subnet together                                  |
| `script06` | Creates a Network Interface Card (NIC)                                         |
| `script07` | Creates a Public IP Address                                                    |
| `script08` | Creates a Network Security Group (NSG) with inbound HTTP & RDP rules           |
| `script09` | Creates a Virtual Machine (Windows Server 2022 Datacenter)                     |
| `script10` | Creates and attaches a Data Disk to an existing VM                             |
| `script11` | Creates a VM with all supporting resources (VNet, Subnet, Public IP, NIC, NSG) |
| `script12` | Creates a VM with Availability Sets & supporting resources                     |
| `script13` | Creates a Locally Redundant Storage Account                                    |
| `script14` | Creates an Azure Web App                                                       |

## 📸 Example Output

Here’s an example of script12 creating a VM (Windows Server 2022 Datacenter) with availability sets & other supporting resources. (VNet, Subnet, Public IP, NIC, NSG)

![VM Creation Output](screenshots/script12.png)
