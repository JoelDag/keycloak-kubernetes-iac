#!/bin/bash
# sets service restart to automatic instead of interactive
sed -i "/#\$nrconf{restart} = 'i';/c\$nrconf{restart} = 'a';" /etc/needrestart/needrestart.conf
echo "Update packages -------------------------------------------------------------------------------------"
apt update
echo "Install Python3 -------------------------------------------------------------------------------------"
apt install -y python3
echo "Install Pip -----------------------------------------------------------------------------------------"
apt install -y python3-pip
echo "Install Ansible -------------------------------------------------------------------------------------"
apt install -y ansible
echo "Install Python Package openstacksdk --------------------------------------------------------------------"
pip3 install openstacksdk
#Terraform
echo "Install Terraform -----------------------------------------------------------------------------------"
apt-get update &&  apt-get install -y gnupg software-properties-common
wget -O- https://apt.releases.hashicorp.com/gpg | \
gpg --dearmor | \
sudo tee /usr/share/keyrings/hashicorp-archive-keyring.gpg > /dev/null
gpg --no-default-keyring \
--keyring /usr/share/keyrings/hashicorp-archive-keyring.gpg \
--fingerprint
echo "deb [signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] \
https://apt.releases.hashicorp.com $(lsb_release -cs) main" | \
tee /etc/apt/sources.list.d/hashicorp.list
apt update
apt-get install -y terraform
echo "Install ansible collection openstack ----------------------------------------------------------------"
ansible-galaxy collection install openstack.cloud
echo "Install ansible collection postgresql ---------------------------------------------------------------"
ansible-galaxy collection install community.postgresql
echo "### Successfully installed required software ###"

echo "1) Configure : setup Openstack Envs -> insert ssh-key in ssh-depot -> adjust config.yml"
echo "2) ansible-playbook  init.yml --ask-vault-pass"

#Terraform installieren
