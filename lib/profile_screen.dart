import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Mengubah dari const ke final karena nilainya dievaluasi saat runtime
    final String avatarUrl = ""; // URL Avatar dikosongkan
    final bool hasAvatar = avatarUrl.isNotEmpty;

    return Scaffold(
      backgroundColor: const Color(0xFFF0F2F5),
      appBar: AppBar(
        title: const Text('Profil', style: TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xFF075E54),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: ListView(
        children: <Widget>[
          const SizedBox(height: 30),
          CircleAvatar(
            radius: 70,
            backgroundColor:
                Colors.blueGrey[200], // Warna background untuk konsistensi
            child: CircleAvatar(
              radius: 65,
              backgroundColor:
                  Colors.blueGrey[300], // Warna background placeholder
              backgroundImage: hasAvatar ? NetworkImage(avatarUrl) : null,
              child: !hasAvatar
                  ? const Icon(
                      Icons.person,
                      color: Colors.white,
                      size: 80, // Ukuran ikon lebih besar
                    )
                  : null,
            ),
          ),
          const SizedBox(height: 20),
          Center(
            child: Text(
              'adi rahmad safei',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.grey[800],
              ),
            ),
          ),
          Center(
            child: Text(
              'adi rahmad safei@email.com',
              style: TextStyle(fontSize: 16, color: Colors.grey[600]),
            ),
          ),
          const SizedBox(height: 30),
          const Divider(),
          _buildProfileOption(context, icon: Icons.person, text: 'Edit Profil'),
          _buildProfileOption(
            context,
            icon: Icons.settings,
            text: 'Pengaturan',
          ),
          _buildProfileOption(context, icon: Icons.security, text: 'Keamanan'),
          _buildProfileOption(
            context,
            icon: Icons.help_outline,
            text: 'Bantuan',
          ),
          const Divider(),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red[400],
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              onPressed: () {
                // Kembali ke halaman login dan hapus semua rute sebelumnya
                context.go('/login');
              },
              child: const Text(
                'Keluar',
                style: TextStyle(fontSize: 18, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileOption(
    BuildContext context, {
    required IconData icon,
    required String text,
  }) {
    return ListTile(
      leading: Icon(icon, color: const Color(0xFF075E54)),
      title: Text(text),
      trailing: const Icon(Icons.chevron_right),
      onTap: () {
        // Aksi ketika opsi di-tap
      },
    );
  }
}
