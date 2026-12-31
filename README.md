# Terraform + AWS EKS + ArgoCD (GitOps)

## Project Overview

This project demonstrates the deployment of a production-oriented Kubernetes infrastructure on AWS using Terraform and GitOps principles with ArgoCD.

The infrastructure is provisioned using Terraform, including AWS VPC networking and an Amazon EKS cluster. ArgoCD is deployed using Helm and Terraform to automate application deployments through a GitOps workflow.

## AWS Architecture Diagram

The following diagram illustrates the AWS infrastructure architecture and GitOps deployment workflow.

The infrastructure is provisioned using Terraform, with Amazon EKS running Kubernetes workloads in private subnets. ArgoCD manages application deployments using the App of Apps pattern.

<p align="center">
  <img src="images/AWS_Terraform_EKS_ArgoCD.JPG" alt="AWS EKS Terraform ArgoCD Architecture" width="100%">
</p>

The project consists of the following components:

- **AWS VPC:** Creates public and private subnets for infrastructure networking.
- **Amazon EKS:** Kubernetes cluster deployed within private subnets.
- **Terraform:** Infrastructure provisioning and ArgoCD deployment.
- **ArgoCD:** GitOps continuous delivery and Kubernetes application management.
- **Helm:** Packages and manages Kubernetes applications.
- **GitHub:** Stores Terraform configurations, Helm Charts, and ArgoCD Application manifests.

## Repository Structure of Terraform-ArgoCD

```
├── images/
|   ├── ArgoCD.JPG
|   └── AWS_Terraform_EKS_ArgoCD.JPG
|
├── ArgoCD-terraform
│   ├── terraform_argocd_eks
│   │   ├── argocd.yaml
│   │   ├── main.tf
│   │   ├── outputs.tf
│   │   └── variables.tf
│   │
│   ├── terraform_argocd_root_eks
│   │   ├── main.tf
│   │   ├── root.yaml
│   │   └── variables.tf
│   │
│   └── deploy_argocd.tf
│
├── EKS-cluster
│   └── eks_cluster_prod
│
├── VPC-terraform
│   ├── main.tf
│   ├── outputs.tf
│   └── variables.tf
│
└── argocd
    ├── HelmCharts
    │   ├── MyChart1
    │   │   ├── templates
    │   │   ├── Chart.yaml
    │   │   ├── values.yaml
    │   │   └── values_prod.yaml
    │   │
    │   └── MyChart2
    │       ├── templates
    │       ├── Chart.yaml
    │       ├── values.yaml
    │       └── values_prod.yaml
    │
    └── k8s-prod
        ├── applications
        │   ├── app1.yaml
        │   └── app2.yaml
        │
        └── root.yaml
```

## Technologies Used

| Category                     | Technologies                        |

| Cloud Provider               | AWS                                 |
| Infrastructure as Code       | Terraform                           |
| Networking                   | AWS VPC, Public and Private Subnets |
| Containerization             | Docker                              |
| Container Registry           | DockerHub                           |
| Container Orchestration      | Kubernetes, Amazon EKS              |
| Package Management           | Helm                                |
| GitOps / Continuous Delivery | ArgoCD                              |
| Version Control              | Git, GitHub                         |
| Operating System             | Linux                               |

## Project Workflow

### 1. AWS VPC Provisioning

- Create AWS VPC using Terraform.
- Configure public and private subnets.
- Configure networking components required for the EKS infrastructure.

### 2. Amazon EKS Cluster Deployment

- Provision an Amazon EKS cluster using Terraform.
- Deploy the EKS cluster within the private subnets.
- Configure Kubernetes access and cluster connectivity.

### 3. ArgoCD Deployment

- Deploy ArgoCD on the EKS cluster using Terraform and Helm.
- Configure ArgoCD using Helm values.
- Deploy the ArgoCD Root Application.

### 4. GitOps Configuration

- Configure the ArgoCD App of Apps pattern.
- Connect ArgoCD to the GitHub repository.
- Configure the Root Application to manage child Applications.
- Synchronize Kubernetes resources from GitHub.

### 5. Application Deployment

- Package applications using Helm Charts.
- Configure application-specific Helm values.
- Deploy applications to the EKS cluster through ArgoCD.
- Manage application deployments using GitOps.

## ArgoCD Dashboard

The following screenshot demonstrates the ArgoCD dashboard running on AWS EKS.

Using the **App of Apps pattern**, the Root Application (`root`) manages two child applications (`myapp1` and `myapp2`).

All three applications are successfully deployed and report **Healthy** and **Synced** status.

\<p align="center">   \<img src="images/ArgoCD.JPG" alt="ArgoCD Dashboard showing Root Application and two child applications with Healthy and Synced status" width="100%"> \</p>

**Application Status:**

- Root Application: Healthy / Synced
- MyApp1: Healthy / Synced
- MyApp2: Healthy / Synced


## GitOps Workflow

ArgoCD continuously monitors the GitHub repository for changes.

When application manifests or Helm Chart configurations are updated in GitHub, ArgoCD detects the changes and synchronizes the desired application state with the Kubernetes cluster.

This approach provides automated and declarative application delivery.

## Project Goals

- Automate AWS infrastructure provisioning using Terraform.
- Deploy and manage Kubernetes infrastructure using Amazon EKS.
- Implement GitOps principles using ArgoCD.
- Manage Kubernetes applications using Helm Charts.
- Demonstrate Infrastructure as Code and Continuous Delivery practices.


