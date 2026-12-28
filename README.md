# Get Daily Information (NETRA): Asisten Suara untuk Tunanetra

**Get Daily Information (NETRA)** adalah aplikasi mobile berbasis Flutter versi **3.0.0+3** yang dirancang untuk membantu penyandang tunanetra memperoleh informasi harian berupa waktu, tanggal, cuaca, dan lokasi hanya melalui perintah suara. Aplikasi bekerja tanpa mekanisme masuk akun dan tanpa penyimpanan data pengguna sehingga privasi tetap terjaga.

---

## 📋 Daftar Isi
1. [Fitur Utama](#-fitur-utama)
2. [Kebutuhan Minimum Perangkat](#-kebutuhan-minimum-perangkat)
3. [Teknologi & Dependencies](#-teknologi--dependencies)
4. [Arsitektur Proyek](#-arsitektur-proyek)
5. [Instalasi & Cara Menjalankan Aplikasi](#-instalasi--cara-menjalankan-aplikasi)
6. [Konfigurasi & Izin](#-konfigurasi--izin)
7. [Etika Data, Privasi, & Atribusi Lisensi](#-etika-data-privasi--atribusi-lisensi)
8. [Rencana Pembaruan v3.1](#-rencana-pembaruan-v31)
9. [Tim Pengembang](#-tim-pengembang)

---

## ✨ Fitur Utama

- 🎙️ **Kontrol Suara Layar Penuh:** Pengguna cukup mengetuk layar di mana saja untuk mulai berbicara tanpa harus mencari tombol tertentu.
- 🕒 **Waktu & Tanggal Luring:** Membacakan jam, hari, tanggal, bulan, dan tahun secara langsung dari sistem perangkat tanpa memerlukan koneksi internet.
- 🌦️ **Informasi Cuaca Lokal:** Mengambil kondisi cuaca dan suhu terkini melalui Open-Meteo API berdasarkan koordinat GPS pengguna.
- 📍 **Detail Lokasi Spesifik:** Membacakan nama jalan serta nama gedung atau area sekitar, termasuk area Politeknik Negeri Batam, menggunakan *Reverse Geocoding* tanpa memunculkan teks error saat data bangunan kosong.
- 🧠 **Pengenalan Kata Kunci Fleksibel:** Mengenali kata kunci jam, hari, tanggal, cuaca, dan lokasi tanpa format kalimat baku, memprioritaskan kata kunci cuaca saat terdapat kata "hari", serta mendukung multi-pertanyaan.
- 🔔 **Notifikasi Kendala & Pembatalan Otomatis:** Memberikan peringatan suara saat ucapan tidak jelas, GPS mati, izin ditolak, atau internet putus, serta membatalkan rekaman secara otomatis saat hening selama 3 sampai 5 detik.
- ♿ **Antarmuka Aksesibel:** Tampilan kontras tinggi dengan umpan balik getaran untuk mendukung navigasi tanpa melihat layar.

---

## 📱 Kebutuhan Minimum Perangkat

- Sistem operasi minimal **Android 6** dan telah diuji pada Emulator Android 6 serta perangkat fisik Redmi Note 12 5G Android 14.
- Mikrofon, pelantang suara, dan fitur getaran.
- Sensor GPS serta koneksi internet aktif untuk fitur cuaca dan lokasi.

---

## 🛠️ Teknologi & Dependencies

Aplikasi ini dibangun menggunakan **Flutter** dan **Dart** dengan memanfaatkan *package* dan API berikut:

- **State & UI:** `flutter_spinkit` untuk animasi pemuatan
- **Voice Interaction:** `speech_to_text` untuk pengenalan suara dan `flutter_tts` untuk pembacaan suara
- **Location & Network:** `geolocator` untuk akses GPS dan `http` untuk permintaan HTTP
- **External APIs:**
  - [Open-Meteo API](https://open-meteo.com/) untuk data cuaca terbuka
  - [Nominatim / OpenStreetMap](https://nominatim.org/) untuk *Reverse Geocoding* detail lokasi

---

## 📂 Arsitektur Proyek

Proyek menerapkan pemisahan tanggung jawab agar kode terstruktur dan mudah dirawat:

```text
lib/
├── main.dart                     # Entry point aplikasi
├── welcome.dart                  # Halaman sambutan awal aplikasi
├── home.dart                     # Antarmuka utama & state management (Gesture, TTS, STT)
└── service/                      # Logika bisnis, data kata kunci, & integrasi API
    ├── command_service.dart      # Pencocokan perintah suara & multi-pertanyaan ke service terkait
    ├── custom_location.dart      # Daftar koordinat dan radius lokasi khusus area kampus
    ├── keyword.dart              # Kumpulan kata kunci perintah suara
    ├── location_service.dart     # Akses GPS, pencocokan lokasi khusus, & Nominatim API
    ├── time_service.dart         # Pengambilan waktu dan tanggal secara luring
    └── weather_service.dart      # Integrasi Open-Meteo API & penerjemah kode cuaca
```

---

## 🚀 Cara Menjalankan Aplikasi

1. Kloning repositori proyek:
   ```bash
   git clone [URL-REPOSITORI-GITHUB]
   cd [NAMA-FOLDER-PROYEK]
   ```
2. Pasang seluruh dependensi Flutter:
   ```bash
   flutter pub get
   ```
3. Jalankan pada perangkat Android fisik atau emulator:
   ```bash
   flutter run
   ```
4. Untuk membangun berkas APK rilis:
   ```bash
   flutter build apk --release
   ```

---

## 🔐 Konfigurasi & Izin (Permissions)

Pastikan izin berikut telah terdaftar pada `android/app/src/main/AndroidManifest.xml`:

- `android.permission.RECORD_AUDIO` untuk merekam perintah suara pengguna.
- `android.permission.ACCESS_FINE_LOCATION` dan `android.permission.ACCESS_COARSE_LOCATION` untuk membaca koordinat GPS.
- `android.permission.INTERNET` untuk mengakses layanan Open-Meteo dan Nominatim.
- `android.permission.VIBRATE` untuk umpan balik getaran saat interaksi layar.

---

## 👥 Tim Pengembang

Proyek ini dikembangkan oleh tim **PBLIF3-PB08** Program Studi Teknik Informatika, Politeknik Negeri Batam:

- **Arnol Hutagalung** — Product Owner & Developer
- **Affatha Rizky Sena** — Scrum Master & Developer