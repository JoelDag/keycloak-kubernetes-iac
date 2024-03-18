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

The process is divided into two stages. First, all Kubernetes resources are deployed. Second, other keycloak configurations are applied. 
To deploy all Kubernetes resources at once, first change the directories to 'infrastructure' and run terraform as follows

```sh
cd infrastructure
terraform apply -auto-approve
```
You will be prompted for a database password, make sure you enter the password specified in ansible/vars/posgresql.yml

After the process finished, Keycloak should be available on the domain you've specified.
Make sure keycloak is available, as it will be configured in the next step.
To set up further keycloak configuration, change the directory to 'keycloak_config' and run terrafor apply again as follows

```sh
cd ../keycloak_config
terraform apply -auto-approve
```



Remove all kubernetes resources and keycloak ressources by executing 

```sh
terraform destroy -auto-approve
```

in both directories 'infrastructure' and 'keycloak_config'