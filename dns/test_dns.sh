#!/usr/bin/env bash
set -euo pipefail

DNS_IP="192.168.57.5"

dig @"$DNS_IP" dns.equipo.test A +noall +answer
dig @"$DNS_IP" negocio.equipo.test A +noall +answer
dig @"$DNS_IP" www.equipo.test CNAME +noall +answer
dig @"$DNS_IP" ftp.equipo.test CNAME +noall +answer
dig @"$DNS_IP" -x 192.168.57.5 +noall +answer
dig @"$DNS_IP" -x 192.168.57.7 +noall +answer