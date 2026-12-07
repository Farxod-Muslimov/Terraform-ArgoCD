## Terraform-ArgoCD 

Name of the folder represent name of the Terraform-ArgoCD

```
|
├── ArgoCD-terraform            
|   ├── terraform_argocd_eks       # Deployment of ArgoCD HelmChart
|   │   ├── argocd.yaml 
|   │   ├── main.tf
|   │   ├── outputs.tf   
|   │   └── variables.tf         
|   ├── terraform_argocd_root_eks  # Deployment of ArgoCD ROOT Application
|   │    ├── main.tf
|   │    ├── root.yaml
|   │    └── variables.tf        
|   └── deploy_argocd.tf
|   │
├── EKS-cluster                # Create AWS EKS Cluster 
|   ├── eks_cluster_prod
|   │           
|   │
└── VPC-terraform              # Create Public and Private Subnets
    ├── main.tf
    ├── outputs.tf  
    └── variables.tf           
``` 
