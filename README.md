# Router Rumah

Tampilan sederhana berbahasa Indonesia untuk mengatur router WiFi rumah **ZTE F670L**. Program berjalan di laptop sendiri, tidak lewat server mana pun.

## Memasang

Unduh semuanya lewat tombol **Code > Download ZIP**, lalu ekstrak. Bisa juga dengan `git clone`.

**Windows:** klik dua kali `pasang-windows.bat`. Ikon Router Rumah muncul di Desktop dan menu Start.

**Linux:** buka terminal di folder ini, lalu jalankan

    sh pasang-linux.sh

Router Rumah muncul di daftar aplikasi.

Setelah dipasang, program menyala otomatis setiap masuk ke komputer. Klik ikonnya untuk membuka halamannya di browser. Pemasangan hanya untuk akunmu, tanpa hak administrator.

Program ini belum ditandatangani, jadi Windows bisa menampilkan peringatan. Lanjutkan lewat **More info > Run anyway** hanya kalau kamu mengunduhnya dari halaman ini.

**Memperbarui:** kalau ada versi baru, pemberitahuannya muncul di halaman Rumah. Klik **Perbarui sekarang**. Dari versi sebelum 1.3.0, unduh lagi dan jalankan pemasangnya sekali lagi.

**Tanpa memasang:** jalankan `router-rumah-windows.exe` atau `./router-rumah-linux`. Browser terbuka sendiri ke http://localhost:17670.

**Menghapus:** `pasang-windows.bat hapus` atau `sh pasang-linux.sh hapus`. Di Windows, tutup dulu jendela Router Rumah.

Laptop harus tersambung ke WiFi rumah. Login memakai akun router di 192.168.1.1, bukan password WiFi.

## Yang bisa dilakukan

- Melihat, memberi nama, dan memblokir perangkat
- Mengatur jam internet, jeda, dan bonus waktu per orang
- Mengganti nama dan password WiFi, termasuk WiFi tamu
- Mengganti password akun router
- Mengetes kecepatan internet dan membandingkannya dengan paketmu
- Melihat pemakaian tiap perangkat dan riwayat internet lemot

## Penting

- Pakai hanya di router milikmu sendiri.
- Baru diuji di ZTE F670L dengan firmware V9.0.11P2N34. Tipe atau firmware lain mungkin tidak jalan.
- Password router tidak ditulis ke disk. Password hanya diingat selama program menyala, supaya bisa login ulang sendiri. Nama perangkat dan riwayat disimpan di laptop ini saja.
- Program menghubungi GitHub untuk mengecek versi baru, serta 1.1.1.1 dan 8.8.8.8 untuk mengecek internet. Tes kecepatan memakai server Cloudflare, hanya saat kamu mengklik tombolnya. Data router tidak dikirim ke mana pun.
- Aplikasi tidak resmi dan tidak berafiliasi dengan ZTE atau penyedia internet.

Keaslian berkas bisa dicek dengan `SHA256SUMS.txt`. Lisensi komponen ada di `LISENSI-PIHAK-KETIGA.txt`.
