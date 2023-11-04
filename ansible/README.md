# Initializing new Kubernetes cluster with ansible

## Prerequisites

- Install ansible locally
- Password for ansible vault
- CentOS 8 Image in Open Stack
- Insert necessery public keys in ./ssh-depot. (One key in one file. Add an return after key line)
  
## Procedure

### Overview

All playbooks located in .local are executeable from loacal machine, all playbooks located in .jumphost should only be executed from jumphost

1. Instanciate jumphost and associate floating ip
2. Set jumphost ip in hosts file
3. Run init_jumphost playbook

```sh
ansible-playbook  local/init_jumphost.yml --ask-vault-pass  
```

4. Instanciate master and worker nodes using the jumphosts public key located in ./ssh-depot/example-open-stack-rsa.pub
5. Ssh into jumphost
6. Set master and worker nodes ips in ./hosts via vim
7. Change directory to openstack-keycloak-23/ansible

```sh
cd openstack-keycloak-23/ansible
```

8. Run init_cluster playbook

```sh
ansible-playbook  jumphost/init_cluster.yml  
```

9. (optional) Run copy_kube_config playbook for accessing cluster via kubectl from local machine over ssh tunnel

```sh
ansible-playbook  local/copy_kube_config.yml
```

installed:
opensatck 
postgres 

ssh depot für postgres 
get kube config 
encryption db passw 