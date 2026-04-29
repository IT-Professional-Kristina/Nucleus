# NUCLEUS — Cloud Energy Infrastructure Platform

## Overview
NUCLEUS is a cloud-native Azure infrastructure project modeled around the physics of energy transformation. Each component mirrors how energy moves through states — from thermal to kinetic to nuclear — reflecting how clinical data moves through a healthcare IT pipeline.

Built to demonstrate core competencies for cloud infrastructure roles in healthcare environments, specifically targeting Epic Beaker lab systems and Azure-based clinical platforms.

## Architecture

| Resource | Azure Service | Energy Concept |
|---|---|---|
| nucleus-rg | Resource Group | The universe — contains everything |
| nucleus-vnet | Virtual Network | The medium through which energy travels |
| nucleusac1 | Container Registry | Stores energy microservices before deployment |
| nucleus-aks | Kubernetes Service | The reactor core — manages all energy processes |
| nucleus-bus | Service Bus | The pipeline carrying energy between states |
| nucleus-cosmos | Cosmos DB | Where energy readings are stored after transformation |
| nucleus-monitor | Log Analytics | Observes and measures all energy activity |

## Skills Demonstrated
- Azure resource provisioning and management
- Kubernetes cluster deployment (AKS)
- Container registry configuration
- Event-driven messaging architecture (Service Bus)
- NoSQL database deployment (Cosmos DB)
- Cloud monitoring and observability
- Infrastructure as Code (Terraform)
- Healthcare IT infrastructure design principles

## Infrastructure as Code
All resources defined in `/terraform/main.tf` using Terraform azurerm provider.

## Target Role
Cloud Infrastructure Engineer — Healthcare/Epic environments