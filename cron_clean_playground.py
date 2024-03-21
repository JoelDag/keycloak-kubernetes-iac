from novaclient.client import Client # https://docs.openstack.org/python-novaclient/2.30.3/api.html
#from neutronclient.v2_0 import clien
import os


def get_nova_credentials_v2():
    d = {}
    d['version'] = '2'
    d['username'] = os.environ['OS_USERNAME']
    d['api_key'] = os.environ['OS_PASSWORD']
    d['auth_url'] = os.environ['OS_AUTH_URL']
    d['project_id'] = os.environ['OS_TENANT_NAME']
    return d

nova_client = Client(**get_nova_credentials_v2())
#neutron = client.Client(**credentials)


servers = nova_client.servers.list()
keypairs = nova_client.keypairs.list()
networks = nova_client.networks.list()
fips = nova_client.floating_ips.list()
volumes = nova_client.volumes.list()

#routers = neutron.list_routers(retrieve_all=True)
#secGroups = neutron.list_security_groups()
#subnets = neutron.list_subnets()

for s in servers:
    nova_client.servers.delete(s)
for n in networks:
    nova_client.networks.delete(n)
for k in keypairs:
    nova_client.keypairs.delete(k)
for ip in fips:
    nova_client.floating_ips.delete(ip)
for v in volumes:
    nova_client.volumes.delete(v)
