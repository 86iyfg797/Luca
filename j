#!/bin/bash
# ANSDP 2026.12.3 pentru serverul cu nginx (ELSA): bash j <cheia>
# Descarcă pachetul criptat, îl decriptează cu cheia primită și verifică amprenta SHA-256. Apoi:
#  - dacă ANSDP este deja instalat (/opt/ansdp): actualizarea semnată (copie de siguranță înainte, revenire automată la eroare);
#  - altfel: instalarea completă.
set -e
cd "$(dirname "$0")"
[ -n "${1:-}" ] || { echo "Lipsește cheia: bash j <cheia>"; exit 1; }
curl --location --fail --silent --show-error -o m https://raw.githubusercontent.com/86iyfg797/luca/t/m
openssl enc -d -aes-256-cbc -pbkdf2 -iter 200000 -pass "pass:$1" -in m -out ansdp_server_nginx.sh 2>/dev/null \
  || { echo "Cheia nu este corectă: verificați literele și cifrele, apoi rulați din nou: bash j <cheia>"; exit 1; }
echo "3aaf3646d76ec18fec16c628aed38a5380750862d63077dbec3ee452a4f98f9f  ansdp_server_nginx.sh" | sha256sum -c --quiet \
  || { echo "Fișierul decriptat nu este cel așteptat: verificați cheia și rulați din nou."; exit 1; }
echo "jdz4DGtfWjPZtiryU+6k1LN9AIE0GAYuIPzbb36MkQ1VkPAgUxe+eHv6yiXsmn+KOKMTnligNY7r3ebVJEEpBw==" | base64 -d > ansdp_server_nginx.sh.sig
rm -f m
if [ -f /opt/ansdp/.env ] && [ -x /usr/local/bin/ansdp ]; then
  echo "ANSDP este deja instalat (versiunea $(cat /opt/ansdp/VERSION 2>/dev/null || echo necunoscută)). Pornește actualizarea semnată la 2026.12.3…"
  /usr/local/bin/ansdp actualizare "$PWD/ansdp_server_nginx.sh" || {
    echo "Actualizarea nu s-a încheiat (serverul a revenit la versiunea anterioară). Dacă instalarea anterioară a rămas neterminată,"
    echo "rulați instalatorul direct (păstrează cheile și datele): bash ansdp_server_nginx.sh"; exit 1; }
else
  echo "Instalatorul este verificat (versiunea 2026.12.3 pentru nginx). Pornește instalarea…"
  exec bash ansdp_server_nginx.sh "${@:2}"
fi
