# Router Rumah

Tampilan sederhana berbahasa Indonesia untuk mengatur router WiFi rumah **ZTE F670L**. Program berjalan di laptop sendiri, tidak lewat server mana pun.

## Unduh

- [Windows](https://github.com/rakaascode/router-rumah-unduh/raw/main/router-rumah-windows.exe)
- [Linux](https://github.com/rakaascode/router-rumah-unduh/raw/main/router-rumah-linux)

## Cara memakai

**Windows:** jalankan `router-rumah-windows.exe`, lalu buka http://localhost:8080. Program ini belum ditandatangani, jadi Windows bisa menampilkan peringatan. Pilih **More info > Run anyway** hanya kalau kamu mengunduhnya dari halaman ini.

**Linux:**

    chmod +x router-rumah-linux
    ./router-rumah-linux

Laptop harus tersambung ke WiFi rumah. Login memakai akun router di 192.168.1.1, bukan password WiFi.

## Yang bisa dilakukan

- Melihat, memberi nama, dan memblokir perangkat
- Mengatur jam internet, jeda, dan bonus waktu per orang
- Mengganti nama dan password WiFi, termasuk WiFi tamu
- Melihat pemakaian tiap perangkat dan riwayat internet lemot

## Penting

- Pakai hanya di router milikmu sendiri.
- Baru diuji di ZTE F670L dengan firmware V9.0.11P2N34. Tipe atau firmware lain mungkin tidak jalan.
- Password router tidak disimpan. Nama perangkat dan riwayat disimpan di laptop ini saja.
- Aplikasi tidak resmi dan tidak berafiliasi dengan ZTE atau penyedia internet.

Keaslian berkas bisa dicek dengan `SHA256SUMS.txt`. Lisensi komponen ada di `LISENSI-PIHAK-KETIGA.txt`.
