#!/bin/bash
# ANSDP 2026.12.7 pentru serverul cu nginx (ELSA): bash q <cheia>
# Descarcă pachetul criptat, îl decriptează cu cheia primită și verifică amprenta SHA-256. Apoi:
#  - dacă ANSDP este deja instalat (/opt/ansdp): actualizarea semnată (copie a bazei înainte, revenire automată la eroare);
#  - altfel: instalarea completă.
set -e
cd "$(dirname "$0")"
[ -n "${1:-}" ] || { echo "Lipsește cheia: bash q <cheia>"; exit 1; }
curl --location --fail --silent --show-error -o z https://raw.githubusercontent.com/86iyfg797/luca/t/z
openssl enc -d -aes-256-cbc -pbkdf2 -iter 200000 -pass "pass:$1" -in z -out ansdp_server_nginx.sh 2>/dev/null \
  || { rm -f z; echo "Cheia nu este corectă: verificați literele și cifrele, apoi rulați din nou: bash q <cheia>"; exit 1; }
echo "06636af4b57be1337c1e4cac3873dcc8c94b01882e56b2a0ffce40bb1544b7aa  ansdp_server_nginx.sh" | sha256sum -c --quiet \
  || { rm -f z; echo "Fișierul decriptat nu este cel așteptat: verificați cheia și rulați din nou."; exit 1; }
echo "BgwDljseIZZntUVF+pnJvVg32zDQb7/9FVIweGXCh09moXjYN+J+JkCkT0n2Y/jKKWYfz3updm9LW14LfCZjAw==" | base64 -d > ansdp_server_nginx.sh.sig
rm -f z
if [ -f /opt/ansdp/.env ] && [ -x /usr/local/bin/ansdp ]; then
  echo "ANSDP este deja instalat (versiunea $(cat /opt/ansdp/VERSION 2>/dev/null || echo necunoscută)). Pornește actualizarea semnată la 2026.12.7…"
  /usr/local/bin/ansdp actualizare "$PWD/ansdp_server_nginx.sh" || {
    echo "Actualizarea nu s-a încheiat (serverul a revenit la versiunea anterioară). Dacă instalarea anterioară a rămas neterminată,"
    echo "rulați instalatorul direct (păstrează cheile și datele): bash ansdp_server_nginx.sh"; exit 1; }
else
  echo "Instalatorul este verificat (versiunea 2026.12.7 pentru nginx). Pornește instalarea…"
  exec bash ansdp_server_nginx.sh "${@:2}"
fi
