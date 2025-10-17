import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// Halaman Registrasi untuk membuat akun pengguna baru.
///
/// Halaman ini memungkinkan pengguna baru untuk mendaftar dengan menyediakan
/// username, email, dan password.
class RegistrationScreen extends StatelessWidget {
  const RegistrationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Mengatur warna background agar konsisten dengan halaman login
      backgroundColor: const Color(0xFFF0F2F5),
      body: Center(
        child: SingleChildScrollView(
          // Padding di sekitar konten untuk memberikan ruang
          padding: const EdgeInsets.symmetric(horizontal: 32.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              // Menggunakan kembali widget logo dari halaman login untuk konsistensi
              _buildLogo(),
              const SizedBox(height: 48.0),

              // Judul Halaman
              const Text(
                'Buat Akun Baru',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8.0),
              Text(
                'Daftar untuk memulai percakapan',
                style: TextStyle(color: Colors.grey[600]),
              ),
              const SizedBox(height: 32.0),

              // Input field untuk username
              _buildTextField(label: 'Username', icon: Icons.person),
              const SizedBox(height: 16.0),

              // Input field untuk email
              _buildTextField(label: 'Email', icon: Icons.email),
              const SizedBox(height: 16.0),

              // Input field untuk password (dengan teks tersembunyi)
              _buildTextField(label: 'Password', icon: Icons.lock, obscureText: true),
              const SizedBox(height: 32.0),

              // Tombol utama untuk aksi registrasi
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF075E54), // Warna utama WhatsApp
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  onPressed: () {
                    // Setelah registrasi berhasil, arahkan pengguna ke dashboard
                    context.go('/dashboard');
                  },
                  child: const Text(
                    'Daftar',
                    style: TextStyle(fontSize: 18, color: Colors.white),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Tombol teks untuk kembali ke halaman login
              TextButton(
                onPressed: () {
                  // Mengarahkan pengguna kembali ke halaman login
                  context.go('/login');
                },
                child: const Text(
                  'Sudah punya akun? Masuk',
                  style: TextStyle(color: Color(0xFF075E54)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Widget untuk membangun dan menampilkan logo aplikasi.
  /// Desainnya konsisten dengan halaman login.
  Widget _buildLogo() {
    return Column(
      children: [
        Image.asset(
          'assets/images/logo.png', // Pastikan path aset ini benar
          height: 80,
        ),
        const SizedBox(height: 16),
        const Text(
          'WhatsApp Clone',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Color(0xFF075E54),
          ),
        ),
      ],
    );
  }

  /// Widget helper untuk membangun input field yang dapat digunakan kembali.
  ///
  /// [label] adalah teks yang ditampilkan sebagai placeholder.
  /// [icon] adalah ikon yang ditampilkan di sebelah kiri input field.
  /// [obscureText] digunakan untuk menyembunyikan input (untuk password).
  Widget _buildTextField({
    required String label,
    required IconData icon,
    bool obscureText = false,
  }) {
    return TextField(
      obscureText: obscureText,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: const Color(0xFF075E54)),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        filled: true,
        fillColor: Colors.white,
      ),
    );
  }
}
