#!/usr/bin/env bash
# Executer avec sudo dans la VM indiquee. Ne pas utiliser dans gw01.
set -Eeuo pipefail
role=${1:?Utilisation : sudo bash host-firewall.sh bastion01|infra01|app01|obs01|client01}
test "$(hostname -s)" = "$role" || { echo "Nom de machine different : verifier"; exit 1; }
case "$role" in bastion01|infra01|app01|obs01|client01) ;; *) exit 1;; esac
ufw default deny incoming
ufw default allow outgoing
ufw allow from 10.20.30.20 to any port 9100 proto tcp
if [ "$role" = bastion01 ]; then
 ufw allow from 10.20.30.50 to any port 22 proto tcp
else
 ufw allow from 10.20.30.10 to any port 22 proto tcp
fi
case "$role" in
infra01)
 for net in 10.20.10.0/24 10.20.20.0/24 10.20.30.0/24; do
  ufw allow from "$net" to any port 53 proto udp
  ufw allow from "$net" to any port 53 proto tcp
 done
 for port in 389 445 631; do ufw allow from 10.20.20.0/24 to any port "$port" proto tcp; done
 ufw allow from 10.20.30.50 to any port 631 proto tcp
 ;;
app01)
 for net in 10.20.20.0/24 10.20.30.50; do
  ufw allow from "$net" to any port 80 proto tcp
  ufw allow from "$net" to any port 443 proto tcp
 done
 ufw allow from 10.20.30.20 to any port 8080 proto tcp
 ;;
obs01)
 for ip in 10.20.10.20 10.20.20.10; do ufw allow from "$ip" to any port 22 proto tcp; done
 for port in 3000 9090; do ufw allow from 10.20.30.50 to any port "$port" proto tcp; done
 ;;
esac
ufw --force enable
ufw status numbered
