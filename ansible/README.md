# Initializing new Kubernetes cluster with ansible

## Prerequisites

### Local
>If you are using an ubuntu deployment host, run setup_ubuntu.sh to install all required Software. 
The individual configurations are still required.

```sh
sudo sh setup_ubuntu.sh
```
> If you are using another deployment method just follow the instructions below

- VPN Connection to University Network must be active
- Change working directory to 'ansible'
- Install ansible locally
- Install openstacksdk



```sh
pip install openstacksdk
```

- Install ansible collection openstack.cloud

```sh
ansible-galaxy collection install openstack.cloud
```

- Install ansible collection community.postgresql

```sh
ansible-galaxy collection install community.postgresql
```
> Individual Configuration 

- Insert necessery public keys in ./ssh-depot. (One key in one file. Add a return after key line)
- The following enviroment variables must be set and availible for ansible

```env
OS_AUTH_URL=https://site.example.org:5000
OS_PROJECT_ID=00000000000000000000000000000000
OS_PROJECT_NAME=pilot
OS_USER_DOMAIN_NAME=Default
OS_PROJECT_DOMAIN_ID=default
OS_USERNAME=YOUR_USERNAME
OS_PASSWORD=YOUR_PASSWORD
OS_REGION_NAME=RegionOne
OS_INTERFACE=public
OS_IDENTITY_API_VERSION=3
```

- The following required variables must be set in ./vars/config.yml

```yml
os_key_pair_name: NAME_OF_SSH_KEY_PAIR_PROVIDED_IN_OPEN_STACK
```

- Configure in **./hosts** how much nodes should be created for the k8s cluster and which ip address will be associated with which node (hostnames schema should not be changed [k8s-master, k8s-worker-NUMBER])
- Configure correct private key file with **ansible_ssh_private_key_file**

#### Example with 3 nodes

```sh
[kubernetes_master_nodes]
k8s-master ansible_host=203.0.113.12

[kubernetes_worker_nodes]
k8s-worker-1 ansible_host=203.0.113.23
k8s-worker-2 ansible_host=203.0.113.16

[postgresql]
postgresql ansible_host=203.0.113.6

[nginx]
nginx ansible_host=203.0.113.9


[kubernetes:children]
kubernetes_worker_nodes
kubernetes_master_nodes

[kubernetes:vars]
ansible_ssh_user=centos 
ansible_ssh_private_key_file=~/.ssh/example-open_stack-rsa
 
[ubuntu:children]
postgresql
nginx

[ubuntu:vars]
ansible_ssh_user=ubuntu 
ansible_ssh_private_key_file=~/.ssh/example-open_stack-rsa

[all:vars]
ansible_ssh_common_args='-o UserKnownHostsFile=/dev/null'

```

### Open Stack

- In config.yml defined images must be availible in Open Stack
- In config.yml defined flavours must be availible in Open Stack
- In hosts defined public ips musst be availible in Open Stack

## Procedure

If cluster is already initialized, you can fetch the kube config with the following command. Will be availible in k8s-resource.

```sh 
ansible-playbook  get_access.yml 
```

With ssh_tunnel.sh you can start an SSH tunnel for accessing cluster via kubectl or terraform.

### If cluster is not initialized

Run playbook for cluster initialization (password for postgresql.yml config required)

```sh
ansible-playbook  init.yml --ask-vault-pass  
```

Afterwards you can deploy kubernetes infrstructure with terraform

[Deploy Kubernetes Ressources](../kubernestes/README.md)

### Edit Postgresql Config

Decrypt postgresql.yml

```sh 
ansible-vault decrypt postgresql.yml
```

Encrypt postgresql.yml

```sh 
ansible-vault encrypt postgresql.yml
```
