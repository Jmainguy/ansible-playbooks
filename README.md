# Ansible Playbooks for Infrastructure Management

## Description

This repository contains Ansible playbooks designed for managing and automating infrastructure tasks. These playbooks help streamline the deployment, configuration, and maintenance of various systems and services.

## DNS (BIND)

The DNS role configures BIND on ns1, ns2 and ns3.vpsaddict.com. Edit static records in `roles/dns/files/zones/`, increase the SOA serial, then run `ansible-playbook -i hosts playbook.yml --limit dns --tags dns` from an up-to-date checkout. The role checks changed static zones against the deployed serial and rejects an inventory that would silently remove a configured zone. Use `dns_retired_zones` for deliberate zone removals.

### Kubernetes certificate challenges

`acme.standouthost.com` is delegated to the three authoritative servers. The cert-manager TSIG key may update TXT records only inside that child. Ansible seeds its master file once and leaves subsequent records and journals to BIND. The parent zone, website addresses and mail records are maintained in Git.

The RFC 2136 ClusterIssuer in `manifests/cert-manager-clusterissuer-rfc2136.yaml` follows CNAMEs. For a new DNS-01 certificate, add a static CNAME at the exact challenge name to a distinct owner in the child, then apply DNS before requesting the certificate. For example, `_acme-challenge.www.standouthost.com.` points to `www.acme.standouthost.com.`. The apex and wildcard for `standouthost.com` use `_acme-challenge.standouthost.com.`. Existing HTTP-01 certificates keep using their own issuer.

## K3s pod capacity

`group_vars/k3s.yml` sets `k3s_max_pods: 200` for K3s nodes. A dedicated
playbook installs a kubelet configuration drop-in for both servers and agents.
Host variables can override the limit. Ensure each node has enough pod IPs,
CPU, and memory before increasing it further.

Run `ansible-playbook -i hosts k3s-pod-capacity.yml` to deploy the limit.
This requires K3s v1.32+ and local kubectl access to both cluster contexts.
It preserves existing service and networking options, restarts K3s only when
the drop-in changes, and verifies each node is Ready with the expected pod
capacity before proceeding. A control-plane restart briefly interrupts its API.

## Usage

```bash
ansible-playbook -i hosts playbook.yml
```
