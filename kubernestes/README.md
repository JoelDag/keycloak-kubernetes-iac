# Deploy Kubernetes resources with terraform

## Prerequisites

- Change working directory to 'kuberntes'
- Install terraform
- Password for keycloak database
- Ensure configureable values are set correctly
  - Database parameter in keycloak.yml
- Kubernetes config must be availible in ../ansible/k8s-resource/config
  - You can fetch currect config using ../ansible/get-access.yml playbook
- For accessing cluster via terraform a ssh tunnel must be active
  - The command for doing this can be found in ../ansible/k8s-resource/ssh_tunnel.sh
  - You can update the ssh_tunnel.sh file with current master ip, using ../ansible/get-access.yml

## Procedure

Apply all kubernetes resources at once

```sh
terraform apply -auto-approve
```

Remove all kubernetes resources at once

```sh
terraform destroy -auto-approve
```