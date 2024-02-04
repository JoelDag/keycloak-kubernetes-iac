# Identity management with keycloak deployed on kubernetes

[Deploying Kubernetes cluster and a postgresql database with ansible](ansible/README.md)

[Applying Kubernetes Resources with terraform](kubernetes/README.md)

| Path                       | Description                                  | Size  | Origin | Licence | Comment
|----------------------------|----------------------------------------------|-------|--------|---------|--------|
|./ansible                   | All files for configuring nodes and deploying the kubernetes cluster|201 KB | |||
|./ansible/k8s-resource/calico.yaml |Kubernetes CRD for calico CNI configuration |4 KB | https://docs.tigera.io/calico/latest/getting-started/kubernetes/self-managed-onprem/config-options| Apache License Version 2.0||
|./ansible/k8s-resource/config |Kube-config for accessing kubernetes cluster via kubectl (will be upated after cluster deployment)|8 KB| |||
|./ansible/k8s-resource/ssh_tunnel.sh |Shell script for openning a ssh port forward for using kubectl/ terraform|4 KB| |||
|./ansible/playbooks| All runnable ansible scripts |49 KB| |||
|./ansible/ssh-depot| A directory where all ssh pubblic keys should be placed which should be distributed to all nodes spawned by ansible |16 KB| |||
|./ansible/vars/config.yml|General configuration file|4 KB| |||
|./ansible/vars/join_token|Temporary file which contains the join token for kubernetes worker nodes|8 KB| |||
|./ansible/vars/names.yml|Name conventions|4 KB| |||
|./ansible/vars/nginx-secret.yml|ssl certificate (encrypted)|33 KB| |||
|./ansible/vars/postgresql.yml|posgresql login data (encrypted)|4 KB| |||
|./ansible/vars/variables.yml|Helper variables|4 KB| |||
|./ansible/vars/versions.yml|Version management|4 KB| |||
|./ansible/ansible.cfg|Main ansible config file|20 KB| |||
|./ansible/destroy.yml|Destroys nodes created by ansible|4 KB| |||
|./ansible/get_access.yml|Updates local kube-config and ssh-tunnel.sh located in k8s-resource|4 KB| |||
|./ansible/hosts|Ansible hosts configuration|4 KB| |||
|./ansible/init.yml|Playbook collection running required playbooks for configuring infrstructure (kubernetes, nginx, postgresql ...)|4 KB| |||
|./ansible/README.md|Documentation|4 KB| |||
|||| |||
|./kubernetes                | All files regarding deploying kubernetes objects|114 MB| |||
|./kubernetes/helmcharts/cluster_issuer  |Helm Chart for deploying cluster issuer|12 KB| |||
|./kubernetes/certmanager.tf|Terraform Script for deploying certmanager|4 KB| |||
|./kubernetes/keycloak.tf|Terraform Script for deploying keycloak|4 KB| |||
|./kubernetes/niginx_ingress_controller.tf|Terraform Script for deploying Nginx Ingress Controller|4 KB| |||
|./kubernetes/providers.tf|Terraform providers definition|4 KB| |||
|./kubernetes/README.md|Documentation|4 KB| |||
