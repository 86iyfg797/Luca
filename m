#!/bin/bash
# ANSDP 2026.12.6 pentru serverul cu nginx (ELSA): bash m <cheia>
# Descarcă pachetul criptat, îl decriptează cu cheia primită și verifică amprenta SHA-256. Apoi:
#  - dacă ANSDP este deja instalat (/opt/ansdp): actualizarea semnată (copie a bazei înainte, revenire automată la eroare);
#  - altfel: instalarea completă.
set -e
cd "$(dirname "$0")"
[ -n "${1:-}" ] || { echo "Lipsește cheia: bash m <cheia>"; exit 1; }
curl --location --fail --silent --show-error -o n https://raw.githubusercontent.com/86iyfg797/luca/t/n
openssl enc -d -aes-256-cbc -pbkdf2 -iter 200000 -pass "pass:$1" -in n -out ansdp_server_nginx.sh 2>/dev/null \
  || { rm -f n; echo "Cheia nu este corectă: verificați literele și cifrele, apoi rulați din nou: bash m <cheia>"; exit 1; }
echo "f8a0a3b59d606a096d357e92f86f6150a031bbcf81453717b82db6d68563c7c1  ansdp_server_nginx.sh" | sha256sum -c --quiet \
  || { rm -f n; echo "Fișierul decriptat nu este cel așteptat: verificați cheia și rulați din nou."; exit 1; }
echo "rlUHsNDXrb4IrR/gtk21M6uJCJEAXO6aixLHB3ciVbQmPjlguZggrt50Inc8y/LdtWRhxYGJ2DHVk21jQcGMCQ==" | base64 -d > ansdp_server_nginx.sh.sig
rm -f n
if [ -f /opt/ansdp/.env ] && [ -x /usr/local/bin/ansdp ]; then
  echo "ANSDP este deja instalat (versiunea $(cat /opt/ansdp/VERSION 2>/dev/null || echo necunoscută)). Pornește actualizarea semnată la 2026.12.6…"
  /usr/local/bin/ansdp actualizare "$PWD/ansdp_server_nginx.sh" || {
    echo "Actualizarea nu s-a încheiat (serverul a revenit la versiunea anterioară). Dacă instalarea anterioară a rămas neterminată,"
    echo "rulați instalatorul direct (păstrează cheile și datele): bash ansdp_server_nginx.sh"; exit 1; }
else
  echo "Instalatorul este verificat (versiunea 2026.12.6 pentru nginx). Pornește instalarea…"
  exec bash ansdp_server_nginx.sh "${@:2}"
fi
