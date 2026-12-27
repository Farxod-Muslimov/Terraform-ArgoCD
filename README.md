## Terraform-ArgoCD 

Name of the folder represent name of the Terraform-ArgoCD

```
|
├── argocd
|   ├── HelmCharts                 # All Helm Charts
|   |   ├── MyChart1
|   |   │   ├── templates
|   |   |   |   ├── deployment.yaml
|   |   |   |   ├── service.yaml
|   |   │   ├── Chart.yaml
|   |   │   ├── values_prod.yaml   # PROD Values
|   |   │   └── values.yaml        # Default Values
|   |   └── MyChart2
|   |       ├── templates
|   |       |   ├── deployment.yaml
|   |       |   ├── service.yaml
|   |       ├── Chart.yaml
|   |       ├── values_prod.yaml   # PROD Values
|   |       └── values.yaml        # Default Values
|   |
|   └── k8s-prod                   # EKS Cluster name
|       ├── applications
|       │   ├── app1.yaml
|       │   └── app2.yaml
|       └── root.yaml              # Root ArgoCD Application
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
