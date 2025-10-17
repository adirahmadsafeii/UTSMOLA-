# Blueprint Aplikasi Flutter: Kloning WhatsApp

## Ringkasan Proyek

Proyek ini adalah aplikasi mobile yang meniru fungsionalitas dan desain dasar dari aplikasi pesan populer, WhatsApp. Aplikasi ini dibangun menggunakan Flutter dan Dart, dengan fokus pada pembuatan antarmuka pengguna yang bersih, responsif, dan familiar bagi pengguna.

## Fitur & Desain yang Diimplementasikan

### Versi Awal (MVP)

*   **Navigasi Aplikasi:**
    *   Menggunakan `go_router` untuk manajemen navigasi yang deklaratif dan berbasis URL.
    *   Alur navigasi utama mencakup Halaman Login, Halaman Registrasi, Dashboard, dan Profil.

*   **Halaman Login (`login_screen.dart`):
    *   Desain bersih dengan skema warna yang terinspirasi dari WhatsApp.
    *   Menampilkan logo aplikasi dari aset lokal.
    *   Formulir input untuk "Email" dan "Password".
    *   Tombol "Masuk" dan tautan untuk mendaftar.

*   **Halaman Registrasi (`registration_screen.dart`):
    *   Antarmuka yang konsisten dengan halaman login.
    *   Formulir input untuk "Username", "Email", dan "Password".
    *   Tombol "Daftar" dan tautan untuk masuk.

*   **Halaman Dashboard (`dashboard_screen.dart`):
    *   Diubah dari teks sambutan sederhana menjadi **antarmuka daftar chat** yang fungsional.
    *   Menggunakan `ListView.builder` untuk menampilkan daftar percakapan.
    *   Setiap item daftar (`ListTile`) menampilkan:
        *   Avatar pengguna (dari `NetworkImage`).
        *   Nama pengirim.
        *   Pratinjau pesan terakhir (dengan `overflow: TextOverflow.ellipsis`).
        *   Waktu pesan.
    *   Menggunakan data dummy (model `Chat`) untuk simulasi percakapan nyata.
    *   `AppBar` tetap berisi tombol aksi untuk pencarian, menu, dan navigasi ke halaman profil.

*   **Halaman Profil (`profile_screen.dart`):
    *   Menampilkan detail pengguna seperti foto profil (placeholder), nama, dan email.
    *   Menyediakan daftar opsi seperti "Edit Profil" dan "Pengaturan".
    *   Tombol "Keluar" untuk kembali ke halaman login.

*   **Manajemen Aset:**
    *   Gambar logo aplikasi disimpan di direktori `assets/images/` dan direferensikan dengan benar.

## Rencana Perubahan Saat Ini: Mengubah Dashboard menjadi Antarmuka Chat

Langkah ini bertujuan untuk mengubah halaman dashboard statis menjadi tampilan daftar percakapan yang dinamis, yang merupakan inti dari aplikasi chat.

1.  **Buat Model Data Chat (Selesai):**
    *   Membuat kelas `Chat` di `dashboard_screen.dart` untuk menstrukturkan data setiap percakapan (nama, pesan, waktu, URL avatar).

2.  **Implementasikan `ListView.builder` (Selesai):**
    *   Mengganti widget `Center` di `body` dengan `ListView.builder` untuk menampilkan daftar chat secara efisien.

3.  **Desain Item Daftar Chat (Selesai):**
    *   Menggunakan `ListTile` untuk setiap baris, yang didesain agar terlihat seperti item chat di WhatsApp.
    *   Menambahkan `Divider` untuk memisahkan setiap item chat.

4.  **Gunakan Data Dummy (Selesai):**
    *   Membuat sebuah list `dummyData` yang berisi beberapa objek `Chat` untuk mengisi `ListView` dengan konten yang terlihat realistis.

5.  **Perbarui `blueprint.md` (Selesai):**
    *   Mendokumentasikan transformasi halaman dashboard.
