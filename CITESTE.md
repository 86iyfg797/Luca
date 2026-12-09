# ANSDP 2026.12.6 — transfer temporar, criptat

Fișierele de aici sunt criptate (AES-256, PBKDF2 200 000 de iterații). Cheia nu este în acest depozit; este aceeași ca la
transferul anterior.

| Fișier | Conținut |
|---|---|
| `m` | scriptul pentru VPS: descarcă `n`, îl decriptează, verifică amprenta, apoi instalează sau actualizează ANSDP |
| `n` | instalatorul serverului (aplicația web și APK-ul sunt în el), criptat |
| `arhiva-2026.12.6` | toată versiunea: sursa, APK-ul, instalatorul cu semnătura, cele două filme de previzualizare, raportul testelor, documentația |

Pe VPS, ca root:

```
cd /root
curl -sLo m https://raw.githubusercontent.com/86iyfg797/luca/t/m
bash m <cheia>
```

Arhiva, pe orice calculator cu OpenSSL:

```
curl -sLo arhiva-2026.12.6 https://raw.githubusercontent.com/86iyfg797/luca/t/arhiva-2026.12.6
openssl enc -d -aes-256-cbc -pbkdf2 -iter 200000 -pass pass:<cheia> -in arhiva-2026.12.6 -out arhiva.tar && tar -xf arhiva.tar
```

Amprenta SHA-256 a arhivei decriptate (`arhiva.tar`): `2d4f0e8887ce531e432b328ed8d27ea42b8a702edc5abe00622f4181f9e7d3c4`

Fișierele versiunii 2026.12.5 (`x`, `y`, `arhiva-2026.12.5`) au fost scoase.
