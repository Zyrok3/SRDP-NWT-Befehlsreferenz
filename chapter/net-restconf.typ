#import "@preview/cram-snap:0.2.2": theader

= NET- & RESTCONF

=== SSH-KEX-Algorithm ändern

#table(
  theader[`File ~/.ssh/config`],
  [`HostKeyAlgorithms = +ssh-rsa `], [],
  [`PubkeyAcceptedAlgorithms = +ssh-rsa `], [],
  [`KexAlgorithms +diffie-hellman-group14-sha1 `], [],
)

#table(
  theader[`Windows Powershell`],
  [`ssh -o HostKeyAlgorithms=+ssh-rsa -o KexAlgorithms=+diffie-hellman-group14-sha1 username@IP-address
`], [],
)

#table(
  theader[RESTCONF/NETCONF aktivieren],
  [`netconf-yang`], [],
  [`restconf`], [],
)

#table(
  theader[Webserver aktivieren],
  [`ip http secure-server`], [],
  [`ip http authentication local`], [],
)

#table(
  theader[RESTCONF-Abfrage],
  [```Python
    import json
    import requests.packages
    requests.packages.urllib3.disable_warnings()

    host = "192.168.112.135"
    api_url_full_config = f"https://{host}/restconf/data/Cisco-IOS-XE-native:native"
    api_url_all_interfaces = f"https://{host}/restconf/data/ietf-interfaces:interfaces"

    headers = {
        "Accept": "application/yang-data+json",
        "Content-type":"application/yang-data+json"}
    basic_auth = ("cisco", "cisco")

    resp = requests.get(api_url_full_config, auth=basic_auth, headers=headers, verify=False)

    json_resp = resp.json()["Cisco-IOS-XE-native:native"]
    ```],
)

#colbreak(weak: true)

#table(
  theader[NETCONF-Abfrage],
  [```Python
    import xmltodict
    from ncclient import manager
    from ncclient.operations import GetReply

    m = manager.connect(
        host="192.168.112.135",
        port=830,
        username="cisco",
        password="cisco",
        hostkey_verify=False
    )

    netconf_filter = """
    <filter>
        <native xmlns="http://cisco.com/ns/yang/Cisco-IOS-XE-native" />
    </filter>
    """

    netconf_reply: GetReply = m.get_config(source="running", filter=netconf_filter)

    # XML zu einem Dictionary parsen:
    running_config = xmltodict.parse(netconf_reply.data_xml)
    # oder
    running_config = xmltodict.parse(str(netconf_reply))


    # Dictionary als YAML ausgeben
    import yaml
    with open("running-config.yaml", "w") as outfile:
        outfile.write(yaml.dump(running_config))

    # Dictionary als JSON ausgeben
    import json
    with open("running-config.json", "w") as outfile:
        outfile.write(json.dumps(running_config))
    ```],
)
