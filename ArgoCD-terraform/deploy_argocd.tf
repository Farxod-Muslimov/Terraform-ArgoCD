module "argocd_prod" {
  source           = "./terraform_argocd_eks"
  eks_cluster_name = "k8s-prod"
  chart_version    = "10.20.4"
}

# Can be deployed ONLY after ArgoCD deployment: depends_on = [module.argocd_prod]
module "argocd_prod_root" {
  source             = "./terraform_argocd_root_eks"
  eks_cluster_name   = "k8s-prod"
  git_source_path    = "k8s-prod/applications"
  git_source_repoURL = "git@github.com:Farxod-Muslimov/argocd.git"
}
