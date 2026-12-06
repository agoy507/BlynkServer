# BlynkServer — Blynk Legacy Local Server 0.41.16

Setup server Blynk lokal (legacy 0.41.16) di Oracle Cloud VM, seperti yang
berjalan di `https://blynk.agoy507.my.id:9443/admin`.

> Server legacy ini sudah dihentikan dukungannya oleh pembuatnya. Dipakai
> apa adanya, dengan risiko yang sama seperti instalasi Blynk lokal lainnya.

## Yang ada di repo ini

| File | Keterangan |
| --- | --- |
| `install.sh` | Install Java 11 + unduh server jar |
| `server-0.41.16-java8.jar` | **Tidak ada di repo** — diunduh `install.sh` dari release Peterkn2001 |
| `server.properties` | Port HTTP 8080 / HTTPS 9443, `initial.energy=1000000000` |
| `mail.properties.example` | Template SMTP (salin jadi `mail.properties`, isi kredensial sendiri) |
| `blynk-server.service` | Unit systemd |

**Tidak ikut di repo (sengaja):** `mail.properties` asli (berisi password SMTP),
folder `data/` (akun & token pengguna), `logs/`, dan file jar (biner 21 MB).

## Install

```bash
sudo mkdir -p /home/opc/blynk
sudo chown opc:opc /home/opc/blynk
# salin install.sh, server.properties ke /home/opc/blynk, lalu:
bash /home/opc/blynk/install.sh
```

`install.sh` mengunduh jar dari
https://github.com/Peterkn2001/blynk-server/releases/download/v0.41.16/server-0.41.16-java8.jar

## Konfigurasi mail

```bash
cp mail.properties.example /home/opc/blynk/mail.properties
# edit mail.properties: host, port, username, password, from
chmod 600 /home/opc/blynk/mail.properties
```

## Jalankan sebagai service

```bash
sudo cp blynk-server.service /etc/systemd/system/
sudo systemctl daemon-reload
sudo systemctl enable --now blynk-server.service
sudo systemctl status blynk-server.service
```

## Port

- **8080** — hardware (perangkat Blynk)
- **9443** — aplikasi + admin HTTPS (`/admin`)

Login admin awal: `admin@blynk.cc` (password acak dibuat saat pertama jalan,
lihat log). Energi awal akun baru: 1.000.000.000.
