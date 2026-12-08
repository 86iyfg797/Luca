#!/bin/bash
# ANSDP 2026.12.5 pentru serverul cu nginx (ELSA): bash x <cheia>
# Descarcă pachetul criptat, îl decriptează cu cheia primită și verifică amprenta SHA-256. Apoi:
#  - dacă ANSDP este deja instalat (/opt/ansdp): actualizarea semnată (copie a bazei înainte, revenire automată la eroare);
#  - altfel: instalarea completă.
set -e
cd "$(dirname "$0")"
[ -n "${1:-}" ] || { echo "Lipsește cheia: bash x <cheia>"; exit 1; }
curl --location --fail --silent --show-error -o y https://raw.githubusercontent.com/86iyfg797/luca/t/y
openssl enc -d -aes-256-cbc -pbkdf2 -iter 200000 -pass "pass:$1" -in y -out ansdp_server_nginx.sh 2>/dev/null \
  || { rm -f y; echo "Cheia nu este corectă: verificați literele și cifrele, apoi rulați din nou: bash x <cheia>"; exit 1; }
echo "02e7db7c8557a95e247858b2c894bf1b06d97a78755bfb124bf38ee7de8b9249  ansdp_server_nginx.sh" | sha256sum -c --quiet \
  || { rm -f y; echo "Fișierul decriptat nu este cel așteptat: verificați cheia și rulați din nou."; exit 1; }
echo "wBWYxXXMTzpKpIrzN9c4JCpazU0eaZV+lcmTzayEuVWQjk9wnFsfg4XVAgnDF9XVPNXBaRlMs40fk9NoaYCDBg==" | base64 -d > ansdp_server_nginx.sh.sig
rm -f y
if [ -f /opt/ansdp/.env ] && [ -x /usr/local/bin/ansdp ]; then
  echo "ANSDP este deja instalat (versiunea $(cat /opt/ansdp/VERSION 2>/dev/null || echo necunoscută)). Pornește actualizarea semnată la 2026.12.5…"
  /usr/local/bin/ansdp actualizare "$PWD/ansdp_server_nginx.sh" || {
    echo "Actualizarea nu s-a încheiat (serverul a revenit la versiunea anterioară). Dacă instalarea anterioară a rămas neterminată,"
    echo "rulați instalatorul direct (păstrează cheile și datele): bash ansdp_server_nginx.sh"; exit 1; }
else
  echo "Instalatorul este verificat (versiunea 2026.12.5 pentru nginx). Pornește instalarea…"
  exec bash ansdp_server_nginx.sh "${@:2}"
fi
