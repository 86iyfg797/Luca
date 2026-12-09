# ANSDP 2026.12.7 — transfer temporar, criptat

Fișierele de aici sunt criptate (AES-256, PBKDF2 200 000 de iterații). Cheia nu este în acest depozit; este aceeași ca la
transferurile anterioare.

| Fișier | Conținut |
|---|---|
| `q` | scriptul pentru VPS: descarcă `z`, îl decriptează, verifică amprenta, apoi instalează sau actualizează ANSDP |
| `z` | instalatorul serverului (aplicația web și APK-ul sunt în el), criptat |
| `arhiva-2026.12.7` | APK-ul, instalatorul cu semnătura, sursa, ghidul de instalare |

Pe VPS, ca root:

```
cd /root
curl -sLo q https://raw.githubusercontent.com/86iyfg797/luca/t/q
bash q <cheia>
```

Arhiva, pe orice calculator cu OpenSSL:

```
curl -sLo arhiva-2026.12.7 https://raw.githubusercontent.com/86iyfg797/luca/t/arhiva-2026.12.7
openssl enc -d -aes-256-cbc -pbkdf2 -iter 200000 -pass pass:<cheia> -in arhiva-2026.12.7 -out arhiva.tar && tar -xf arhiva.tar
```

Amprenta SHA-256 a arhivei decriptate (`arhiva.tar`): `7f80ed5bc1d8613d040d8ce729428587d030c8ef3cf9b0bb048de8e4636a9389`

Fișierele versiunii 2026.12.6 (`m`, `n`, `arhiva-2026.12.6`) au fost scoase.
