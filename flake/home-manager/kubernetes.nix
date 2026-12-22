{ pkgs, ... }:
{
  home.packages = with pkgs; [
    dive
    kubectl
    kubectl-cnpg
    kubectl-rabbitmq
    k9s
    talosctl
    argocd
    argo-rollouts
    kubernetes-helm
    kind
    kubeseal
  ];
}
