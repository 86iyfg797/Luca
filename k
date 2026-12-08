#!/bin/bash
# ANSDP 2026.12.4 pentru serverul cu nginx (ELSA): bash k <cheia>
# Descarcă pachetul criptat, îl decriptează cu cheia primită și verifică amprenta SHA-256. Apoi:
#  - dacă ANSDP este deja instalat (/opt/ansdp): actualizarea semnată (copie a bazei înainte, revenire automată la eroare);
#  - altfel: instalarea completă.
set -e
cd "$(dirname "$0")"
[ -n "${1:-}" ] || { echo "Lipsește cheia: bash k <cheia>"; exit 1; }
curl --location --fail --silent --show-error -o p https://raw.githubusercontent.com/86iyfg797/luca/t/p
openssl enc -d -aes-256-cbc -pbkdf2 -iter 200000 -pass "pass:$1" -in p -out ansdp_server_nginx.sh 2>/dev/null \
  || { echo "Cheia nu este corectă: verificați literele și cifrele, apoi rulați din nou: bash k <cheia>"; exit 1; }
echo "5f864d1c4be14d9dcfefc203b71072824f549a8ce2a0ed99ecf8f41b391ef884  ansdp_server_nginx.sh" | sha256sum -c --quiet \
  || { echo "Fișierul decriptat nu este cel așteptat: verificați cheia și rulați din nou."; exit 1; }
echo "V762uhph8iKniOkv9XgIkFrRfW9PeHIq1dTgx83U+6C0F8jFHB0D362I1AUwDa+649VOHIzHaJzxwNQUSPzUCg==" | base64 -d > ansdp_server_nginx.sh.sig
rm -f p
if [ -f /opt/ansdp/.env ] && [ -x /usr/local/bin/ansdp ]; then
  echo "ANSDP este deja instalat (versiunea $(cat /opt/ansdp/VERSION 2>/dev/null || echo necunoscută)). Pornește actualizarea semnată la 2026.12.4…"
  /usr/local/bin/ansdp actualizare "$PWD/ansdp_server_nginx.sh" || {
    echo "Actualizarea nu s-a încheiat (serverul a revenit la versiunea anterioară). Dacă instalarea anterioară a rămas neterminată,"
    echo "rulați instalatorul direct (păstrează cheile și datele): bash ansdp_server_nginx.sh"; exit 1; }
else
  echo "Instalatorul este verificat (versiunea 2026.12.4 pentru nginx). Pornește instalarea…"
  exec bash ansdp_server_nginx.sh "${@:2}"
fi
