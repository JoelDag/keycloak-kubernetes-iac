if [ -d "openstack-keycloak-23" ]; then
    apt update
    apt install python3
    apt install python3-pip
    apt install ansible
    pip3 install openstack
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


