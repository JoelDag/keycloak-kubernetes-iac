from novaclient.client import Client as NovaClient # https://docs.openstack.org/python-novaclient/2.30.3/api.html
from neutronclient.v2_0 import client as NeutronClient
import os


def get_openstack_credentials():
    return {
        'username': os.environ['OS_USERNAME'],
        'password': os.environ['OS_PASSWORD'],
        'auth_url': os.environ['OS_AUTH_URL'],
        'project_name': os.environ['OS_TENANT_NAME'],
        'user_domain_name': 'Default',
        'project_domain_name': 'Default'
    }

nova_client = NovaClient(**get_openstack_credentials())
neutron_client = NeutronClient(**get_openstack_credentials())

servers = nova_client.servers.list()
keypairs = nova_client.keypairs.list()
networks = nova_client.networks.list()
fips = nova_client.floating_ips.list()
volumes = nova_client.volumes.list()

routers = neutron_client.list_routers()['routers']
networks = neutron_client.list_networks()['networks']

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

for network in networks:
    neutron_client.delete_network(network['id'])
for router in routers:
    neutron_client.delete_router(router['id'])
