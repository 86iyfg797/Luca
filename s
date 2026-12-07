#!/bin/bash
# Pornirea instalării serverului ANSDP: bash s <cheia>
# Descarcă instalatorul criptat, îl decriptează cu cheia primită, verifică amprenta SHA-256 și îl rulează.
set -e
cd "$(dirname "$0")"
[ -n "${1:-}" ] || { echo "Lipsește cheia: bash s <cheia>"; exit 1; }
curl --location --fail --silent --show-error -o a https://raw.githubusercontent.com/86iyfg797/luca/t/a
openssl enc -d -aes-256-cbc -pbkdf2 -iter 200000 -pass "pass:$1" -in a -out ansdp_server.sh 2>/dev/null \
  || { echo "Cheia nu este corectă: verificați literele și cifrele, apoi rulați din nou: bash s <cheia>"; exit 1; }
echo "88327c3a7ddd455983bfc45a467b4cbeec329919e045a76dc3f87abd9dc04c89  ansdp_server.sh" | sha256sum -c --quiet \
  || { echo "Fișierul decriptat nu este cel așteptat: verificați cheia și rulați din nou."; exit 1; }
rm -f a
echo "Instalatorul este verificat. Pornește instalarea…"
exec bash ansdp_server.sh "${@:2}"
