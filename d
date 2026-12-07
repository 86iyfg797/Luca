#!/bin/bash
# Raport scurt despre ce rulează deja pe VPS (doar citește, nu schimbă nimic): bash d
# Rezultatul complet rămâne și în /root/ansdp-raport.txt.
exec > >(tee /root/ansdp-raport.txt) 2>&1
echo "== nginx: site-uri active"
for f in /etc/nginx/sites-enabled/* /etc/nginx/conf.d/*.conf; do
    [ -f "$f" ] || continue
    sn=$(grep -hoE '^\s*server_name\s+[^;]+' "$f" | sed -E 's/^\s*server_name\s+//' | tr '\n' ' ')
    ls=$(grep -hoE '^\s*listen\s+[^;]+' "$f" | sed -E 's/^\s*listen\s+//' | tr '\n' ',' | sed 's/,$//')
    dst=$(grep -hoE '^\s*(root|proxy_pass)\s+[^;]+' "$f" | sed -E 's/^\s*//' | sort -u | tr '\n' ' ')
    echo "  $(basename "$f"): [$sn] listen $ls -> $dst"
done
echo "== certificate (/etc/letsencrypt/live)"
for d in /etc/letsencrypt/live/*/; do
    [ -f "$d/cert.pem" ] || continue
    end=$(openssl x509 -enddate -noout -in "$d/cert.pem" | cut -d= -f2)
    sans=$(openssl x509 -noout -ext subjectAltName -in "$d/cert.pem" 2>/dev/null | tail -1 | sed 's/DNS://g; s/^ *//')
    echo "  $(basename "$d"): $sans (până la $end)"
done
echo "== porturi publice"
ss -Hltnp 2>/dev/null | awk '$4 !~ /^(127\.|\[::1\])/ {print "  " $4 "  " $6}' | sed 's/users:((//; s/,pid=[0-9]*,fd=[0-9]*//g; s/))//' | sort -u
echo "== docker"
if command -v docker >/dev/null; then docker ps --format '  {{.Names}}  {{.Image}}  {{.Status}}' 2>/dev/null | head -12; else echo "  nu este instalat"; fi
echo "== /srv/ansdp"
ls -la /srv/ansdp 2>/dev/null | tail -n +2 | awk '{print "  " $NF}' | tr '\n' ' '; echo
ls /srv/ansdp/incoming 2>/dev/null | sed 's/^/  incoming: /'
echo "== domenii (DNS)"
for h in elsa-md.com vps.elsa-md.com www.elsa-md.com; do echo "  $h -> $(getent ahostsv4 $h | awk '{print $1}' | sort -u | tr '\n' ' ')"; done
echo "== memorie"
free -m | awk 'NR==2 {print "  RAM " $2 " MB, folosită " $3 " MB"} NR==3 {print "  swap " $2 " MB"}'
echo "== sistem: $(. /etc/os-release; echo "$PRETTY_NAME"), nginx $(nginx -v 2>&1 | cut -d/ -f2)"
