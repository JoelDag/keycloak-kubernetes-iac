if [ -d "openstack-keycloak-23" ]; then
    apt update
    apt install python3
    apt install python3-pip
    apt install ansible
    pip3 install openstack
    #Terraform
    apt-get update &&  apt-get install -y gnupg software-properties-common
    wget -O- https://apt.releases.hashicorp.com/gpg | gpg --dearmor | tee /usr/share/keyrings/hashicorp-archive-keyring.gpg > /dev/null
    gpg --no-default-keyring --keyring /usr/share/keyrings/hashicorp-archive-keyring.gpg --fingerprint
    echo "deb [signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] https://apt.releases.hashicorp.com $(lsb_release -cs) main" | sudo tee /etc/apt/sources.list.d/hashicorp.list
    apt update
    apt-get install terraform

    cd openstack-keycloak-23/ansible
    ansible-galaxy collection install openstack.cloud
    ansible-galaxy collection install community.postgresql
    echo "### Successfully installed required software ###"

    echo "1) Configure : setup Openstack Envs -> insert ssh-key in ssh-depot -> adjust config.yml"
    echo "2) ansible-playbook  init.yml --ask-vault-pass"
  else
    echo "Please clone the Repository first"
    echo "git clone  https://site.example.org/studarbeiten/studarb-23-24/openstack-keycloak-23.git"
  fi


#Terraform installieren
