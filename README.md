# ✨ SiGiNas: Sistem Informasi Gizi Nasional ✨  
🍲 *Aplikasi Monitoring Program Makan Bergizi Gratis oleh Pemerintah Indonesia 🇮🇩*

---

## 📖 Deskripsi Singkat Proyek

**SiGiNas** adalah aplikasi mobile inovatif yang dirancang untuk merevolusi pemantauan dan pengelolaan program makan bergizi gratis di sekolah-sekolah seluruh Indonesia. Dikembangkan sebagai bagian dari inisiatif pemerintah, aplikasi ini menyederhanakan pelaporan harian dari pihak sekolah dan menyediakan data statistik real-time bagi pihak admin.

Dengan **SiGiNas**, program bantuan gizi dapat berjalan lebih transparan, efisien, dan tepat sasaran—memastikan setiap anak menerima nutrisi yang layak.

---

## 🚀 Fitur Unggulan

### 🔐 Autentikasi Pengguna Aman
- Sistem login & registrasi tangguh.
- Role pengguna jelas: **Admin** dan **Sekolah**.
  
### ✅ Verifikasi Akun Sekolah oleh Admin
- Proses verifikasi sekolah yang efisien.
- Hanya sekolah terdaftar dan valid yang dapat berpartisipasi.

### 📊 Laporan Statistik Nasional (Admin)
- **Ringkasan Cepat**: Total sekolah & laporan harian.
- **Grafik Pertumbuhan**: Data siswa penerima bantuan dari Firestore.
- **Pantauan Cepat**: Daftar sekolah belum melapor.
- **Tabel Interaktif**: Filter berdasarkan provinsi, jenjang, dan tanggal.

### 📸 Laporan Harian Siswa (Sekolah)
- **Daftar Siswa Lengkap**: Mudah diakses oleh sekolah.
- **Status Harian**: Indikator "Sudah Lapor" atau "Belum Lapor".
- **Form Laporan**: Input gambar (sebelum/sesudah makan) + keterangan.

### ➕ Manajemen Data Siswa
- Tambah siswa langsung oleh pihak sekolah.
- Menjaga data tetap **up-to-date**.

### 📚 Artikel Edukatif Gizi
- **Preview Singkat** & tampilan artikel lengkap.
- **Akses Offline**: Konten tetap bisa dibaca tanpa internet.

### 🤖 Chatbot Gizi Interaktif
- **Asisten Virtual**: Menjawab pertanyaan umum terkait gizi dan pelaporan.
- **Panduan Cepat**: Memberikan bantuan penggunaan aplikasi bagi pengguna baru.
- **Akses Mudah**: Tersedia melalui tombol chatbot di halaman utama.


### 🧭 Navigasi Cerdas
- Bottom navigation yang adaptif berdasarkan **role pengguna**.

### 🔌 Dukungan Offline Penuh
- Firestore & Storage di-*cache* secara lokal.
- Aplikasi tetap berfungsi optimal tanpa koneksi internet.

### ☁️ Otomatisasi Backend dengan Cloud Functions
- Statistik & status laporan ter-update otomatis.
- Mengurangi beban kerja manual pihak admin.

---

## 🛠️ Teknologi yang Digunakan

| Kategori             | Teknologi                                                                 |
|----------------------|---------------------------------------------------------------------------|
| **Frontend**         | Flutter (Dart)                                                            |
| **State Management** | `setState`, `StreamBuilder`, `FutureBuilder`                              |
| **Grafik**           | `fl_chart`                                                                |
| **Gambar**           | `image_picker`, `flutter_image_compress`, `cached_network_image`         |
| **Backend**          | Google Firebase                                                           |
| **Autentikasi**      | Firebase Authentication (Email & Password)                                |
| **Database**         | Cloud Firestore                                                           |
| **Penyimpanan File** | Firebase Storage                                                          |
| **Logika Backend**   | Firebase Cloud Functions                                                  |

---

## 🧑‍💻 Informasi Kelompok

> **Proyek Tugas Akhir - Mata Kuliah Mobile Programming Lanjutan**

👥 **Kelompok 11**  
- **Najhan Ibra Susatiawan** (NIM: 22343007)  
- **Rahmat Hidayat** (NIM: 22343027)

---

## 🔐 Chatbot dan API Key

Chatbot memanggil Gemini melalui **Firebase AI Logic**, jadi key Gemini tidak disimpan di kode maupun di APK.

1. Buka Firebase Console, lalu pilih **AI Services > AI Logic**.
2. Aktifkan **Gemini Developer API**.
3. Daftarkan aplikasi Android di **App Check** dengan Play Integrity.
4. Jalankan `flutter pub get`, lalu `flutter run`.
5. Untuk versi debug, salin token debug dari log dan daftarkan di **App Check > Manage debug tokens**. Jangan simpan token itu di repo.

Key di `google-services.json` dan `firebase_options.dart` adalah key Firebase. Jangan masukkan *Generative Language API* ke daftar API yang diizinkan untuk key tersebut.
