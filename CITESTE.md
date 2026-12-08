# ANSDP 2026.12.4 — transfer temporar, criptat

Fișierele de aici sunt criptate (AES-256, PBKDF2 200 000 de iterații). Cheia nu este în acest depozit.

| Fișier | Conținut |
|---|---|
| `k` | scriptul pentru VPS: descarcă `p`, îl decriptează, verifică amprenta, apoi instalează sau actualizează ANSDP |
| `p` | instalatorul serverului (aplicația web și APK-ul sunt în el), criptat |
| `arhiva` | toată versiunea: sursa, APK-ul, instalatorul cu semnătura, filmul de previzualizare, raportul testelor, documentația |

Pe VPS, ca root:

```
cd /root
curl -sLo k https://raw.githubusercontent.com/86iyfg797/luca/t/k
bash k <cheia>
```

Arhiva, pe orice calculator cu OpenSSL:

```
curl -sLo arhiva https://raw.githubusercontent.com/86iyfg797/luca/t/arhiva
openssl enc -d -aes-256-cbc -pbkdf2 -iter 200000 -pass pass:<cheia> -in arhiva -out arhiva.tar && tar -xf arhiva.tar
```

Amprenta SHA-256 a arhivei decriptate (`arhiva.tar`): `fac146463f4820d9979b0b9255ce8bd69e1581ec3eb840b61cc213ee2be834f1`
