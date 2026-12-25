# CapKTP — Aplikasi Android Watermark KTP ke PDF (100% Offline)

**CapKTP** adalah aplikasi Android (mendukung **APK Native via Capacitor** sekaligus **Offline PWA** yang langsung bisa dipasang di layar utama HP Android) untuk menambahkan watermark pada foto KTP lalu mengekspornya sebagai file **PDF siap kirim**.

Seluruh proses — mulai dari membaca foto, memutar/mengatur posisi, menggambar watermark, menghapus metadata EXIF, hingga merakit file PDF — dilakukan **100% lokal di perangkat Anda**. Tidak ada foto KTP atau NIK yang pernah dikirim ke server mana pun.

---

## Fitur Utama

1. **Input Foto KTP Praktis**
   - Ambil langsung dari **Kamera** HP atau pilih dari **Galeri / File** (JPG, PNG, WEBP).
   - **Putar Kiri / Kanan (90°)**, **Geser posisi (drag/touch)**, **Zoom**, serta pilihan bingkai **Pas Rasio e-KTP (85,6 × 54 mm)** atau **Foto Utuh**.
   - **Mode Hitam-Putih** opsional + pengaturan **Kecerahan & Kontras**.
   - Tombol **Contoh KTP Dummy** untuk mencoba fitur dengan aman tanpa memakai KTP asli.

2. **Watermark Lengkap & Anti-Crop**
   - **Digunakan untuk apa (Keperluan)** — input bebas + tombol cepat (Verifikasi Akun, Pembukaan Rekening Bank, Pendaftaran Kerja, Pengajuan Kredit, Sewa Properti/Kendaraan, Administrasi & Perizinan).
   - **Dikirim ke pihak mana (Penerima)** — input bebas + riwayat teks lokal opsional (bisa dihapus kapan saja).
   - **Tanggal Otomatis Indonesia** — otomatis terisi tanggal hari ini (contoh: `25 Desember 2026`), dengan opsi **Sertakan jam (WIB/WITA/WIT)** atau ubah tanggal manual.
   - **Catatan tambahan opsional** (mis. `BERLAKU 1X • TIDAK UNTUK PINJOL`).
   - **4 Pola Anti-Crop**: *Diagonal* (rekomendasi), *Berulang (Grid)*, *Pita Tengah*, dan *Bingkai*.
   - Kustomisasi **warna**, **transparansi**, **ukuran teks**, **sudut kemiringan**, dan **outline kontras** agar tulisan e-KTP tetap terbaca jelas.

3. **Output PDF Aman & Siap Kirim**
   - **Watermark menyatu di pixel gambar (JPEG DCTDecode di dalam PDF 1.4)** sehingga **tidak bisa dihapus sebagai layer teks terpisah** di editor PDF.
   - **Metadata EXIF otomatis terhapus** (GPS lokasi, merek/model HP, waktu jepret) karena gambar dirender ulang di Canvas sebelum menjadi PDF.
   - **2 Format Halaman PDF**:
     - **A4 Lengkap**: foto KTP jelas + kotak ringkasan keperluan/penerima/tanggal + peringatan keamanan + watermark latar kertas tipis opsional (pilihan skala *Besar Jelas* atau *Asli 85,6 × 54 mm*).
     - **Pas Kartu (Compact PDF)**: pas seukuran kartu, cocok untuk portal upload KYC.
   - **3 Pilihan Kualitas & Ukuran File** (*Kecil*, *Standar*, *Tinggi*) lengkap dengan estimasi ukuran KB/MB sebelum ekspor.
   - **Nama file otomatis rapi**: contoh `KTP_Bank-BCA_Pembukaan-Rekening-Bank_2026-12-25.pdf`.
   - **Bagikan PDF** langsung ke WhatsApp, Gmail, Telegram, Drive (Android Share Sheet), **Unduh PDF**, atau **Unduh PNG**.
   - Tombol **Hapus & Buat Baru** untuk membersihkan foto KTP dari memori aplikasi setelah selesai.

---

## Cara Menggunakan

### Opsi 1 — Langsung Pakai di Windows / HP Android (Instan, Tanpa Install Android Studio)
1. Di laptop Windows, klik ganda **`jalankan_app.bat`** (atau jalankan `python -m http.server 8080 --directory www`).
2. Buka `http://localhost:8080` di browser.
3. Untuk memasang sebagai aplikasi di HP Android (PWA Offline):
   - Unggah folder `www/` ke hosting HTTPS statis (misalnya GitHub Pages, Netlify, atau Cloudflare Pages), lalu buka URL-nya di **Chrome Android**.
   - Ketuk menu **⋮ → Tambahkan ke layar utama / Instal aplikasi**.
   - Setelah terpasang, **CapKTP** berjalan **100% offline** tanpa koneksi internet.

### Opsi 2 — Build File `.apk` Android Otomatis via GitHub Actions (Tanpa Install Android Studio di Laptop)
Repositori ini sudah dilengkapi file [build-apk.yml](.github/workflows/build-apk.yml).
1. Push folder proyek ini ke repositori GitHub Anda.
2. Buka tab **Actions** → pilih workflow **Build CapKTP Android APK** → klik **Run workflow**.
3. Setelah selesai, unduh file **`CapKTP-debug-apk`** (`app-debug.apk`) dari bagian **Artifacts**.
4. Pindahkan `.apk` ke HP Android dan pasang.

### Opsi 3 — Build File `.apk` Lokal di Android Studio
Membutuhkan **Node.js 18+**, **Java 17**, dan **Android Studio / Android SDK**:
```bash
npm install
npx cap add android
npx cap sync android
npx cap open android
```
Lalu di Android Studio pilih **Build → Build Bundle(s) / APK(s) → Build APK(s)**.

---

## Struktur Proyek

```text
KTP/
├── www/                         # Aplikasi utama (100% offline, zero external deps)
│   ├── index.html               # UI mobile-first Material 3 (Bahasa Indonesia)
│   ├── css/styles.css           # Tema Light & Dark responsif
│   ├── js/
│   │   ├── app.js               # Controller state, gesture, & interaksi UI
│   │   ├── watermark-engine.js  # Engine Canvas: koreksi foto, watermark, halaman A4
│   │   ├── pdf-generator.js     # Generator PDF 1.4 murni JS (zero dependency)
│   │   ├── sample-ktp.js        # Generator contoh KTP dummy untuk tes aman
│   │   ├── platform.js          # Adapter Share/Save (Capacitor Android + Web)
│   │   └── utils.js             # Format tanggal ID, sanitasi nama file, riwayat lokal
│   ├── icons/                   # Ikon PWA & Android (192, 512, maskable, favicon)
│   ├── manifest.webmanifest     # Web App Manifest Android
│   └── sw.js                    # Service Worker cache-first offline
├── capacitor.config.json        # Konfigurasi proyek native Android Capacitor
├── package.json                 # Dependensi build Capacitor & script test
├── .github/workflows/build-apk.yml  # CI otomatis build APK Android
├── jalankan_app.bat             # Shortcut server lokal Windows
└── tests/
    ├── unit.test.mjs            # Pengujian unit JS & validasi struktur byte PDF 1.4
    └── e2e_verify.py            # Pengujian E2E Playwright (Android viewport + PDF render)
```

---

## Menjalankan Pengujian Otomatis

```bash
# Unit test utilitas & parser struktur byte PDF 1.4
node --test tests/unit.test.mjs

# End-to-end visual test (Playwright + Android viewport + verifikasi PDF download)
python tests/e2e_verify.py
```

---

## Catatan Privasi & Keamanan
- Aplikasi ini **tidak memiliki backend, database cloud, tracker, ataupun CDN eksternal**.
- Satu-satunya data yang dapat disimpan lokal (`localStorage`) adalah **tema (terang/gelap)** dan **teks nama pihak penerima terakhir** (bukan foto/NIK), dan dapat dihapus satu klik lewat tombol **Hapus**.
- Untuk keamanan maksimal saat mengirim KTP, gunakan pola **Diagonal** atau **Berulang**, isi tujuan spesifik, dan selalu periksa pratinjau agar NIK & nama tetap terbaca jelas.
