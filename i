#!/bin/bash
# Instalarea serverului ANSDP pentru serverul cu nginx (ELSA): bash i <cheia>
# Descarcă instalatorul criptat, îl decriptează cu cheia primită, verifică amprenta SHA-256 și îl rulează.
set -e
cd "$(dirname "$0")"
[ -n "${1:-}" ] || { echo "Lipsește cheia: bash i <cheia>"; exit 1; }
curl --location --fail --silent --show-error -o n https://raw.githubusercontent.com/86iyfg797/luca/t/n
openssl enc -d -aes-256-cbc -pbkdf2 -iter 200000 -pass "pass:$1" -in n -out ansdp_server_nginx.sh 2>/dev/null \
  || { echo "Cheia nu este corectă: verificați literele și cifrele, apoi rulați din nou: bash i <cheia>"; exit 1; }
echo "bbf0bc5f9ab01e9ee54a6d9f61ed532a7114b494f9809147b0c5423b39990325  ansdp_server_nginx.sh" | sha256sum -c --quiet \
  || { echo "Fișierul decriptat nu este cel așteptat: verificați cheia și rulați din nou."; exit 1; }
rm -f n
echo "Instalatorul este verificat (versiunea 2026.12.2 pentru nginx). Pornește instalarea…"
exec bash ansdp_server_nginx.sh "${@:2}"
