# ANSDP 2026.12.5 — transfer temporar, criptat

Fișierele de aici sunt criptate (AES-256, PBKDF2 200 000 de iterații). Cheia nu este în acest depozit.

| Fișier | Conținut |
|---|---|
| `x` | scriptul pentru VPS: descarcă `y`, îl decriptează, verifică amprenta, apoi instalează sau actualizează ANSDP |
| `y` | instalatorul serverului (aplicația web și APK-ul sunt în el), criptat |
| `arhiva-2026.12.5` | toată versiunea: sursa, APK-ul, instalatorul cu semnătura, filmul de previzualizare, raportul testelor, documentația |

Pe VPS, ca root:

```
cd /root
curl -sLo x https://raw.githubusercontent.com/86iyfg797/luca/t/x
bash x <cheia>
```

Arhiva, pe orice calculator cu OpenSSL:

```
curl -sLo arhiva-2026.12.5 https://raw.githubusercontent.com/86iyfg797/luca/t/arhiva-2026.12.5
openssl enc -d -aes-256-cbc -pbkdf2 -iter 200000 -pass pass:<cheia> -in arhiva-2026.12.5 -out arhiva.tar && tar -xf arhiva.tar
```

Amprenta SHA-256 a arhivei decriptate (`arhiva.tar`): `f4c5a6c10f51da3dc455fe125c6307ee9adf34cc2f8f64f91a8d88caf448d6e4`

Fișierele versiunii 2026.12.4 (`k`, `p`, `arhiva`) au fost scoase.
