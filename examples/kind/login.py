"""Exercise the local issuer over pinned TLS. Never log response bodies."""
import base64
import json
import secrets
import ssl
import time
from pathlib import Path
from urllib.error import HTTPError
from urllib.parse import urlencode
from urllib.request import build_opener, HTTPSHandler, ProxyHandler, Request

issuer = "https://127.0.0.1:8443/realms/access"
context = ssl.create_default_context(cafile=".demo/tls.crt")
client = build_opener(ProxyHandler({}), HTTPSHandler(context=context))


def request(url, data=None, headers=None):
    req = Request(url, data=data, headers=headers or {})
    with client.open(req, timeout=15) as response:
        return json.load(response)


def check(valid, message):
    if not valid:
        raise SystemExit("FAIL " + message)
    print("PASS " + message)


config = request(issuer + "/.well-known/openid-configuration")
protocol = issuer + "/protocol/openid-connect/"
check(config["issuer"] == issuer and config["token_endpoint"] == protocol + "token"
      and config["userinfo_endpoint"] == protocol + "userinfo", "TLS and OIDC discovery")


def login(password):
    form = urlencode(dict(client_id="portal", grant_type="password", scope="openid",
                          username="demo", password=password))
    return request(config["token_endpoint"], form.encode())


tokens = login(Path(".demo/user").read_text())
access = tokens["access_token"]
check(bool(tokens["id_token"] and access), "ID and access tokens issued")
profile = request(config["userinfo_endpoint"], headers={"Authorization": "Bearer " + access})
# Inspect claims only after the issuer has accepted this token at UserInfo.
claims = json.loads(base64.urlsafe_b64decode(access.split(".")[1] + "=="))
check(profile["sub"] == claims["sub"] and claims["iss"] == issuer
      and claims["azp"] == "portal" and claims["exp"] > time.time(), "UserInfo and token subject")
check("member" in claims["realm_access"]["roles"], "group grants member role")
try:
    login(secrets.token_hex(24))
except HTTPError as error:
    check(error.code in (400, 401) and json.load(error)["error"] == "invalid_grant",
          "wrong password rejected (invalid_grant)")
else:
    raise SystemExit("FAIL invalid password accepted")
