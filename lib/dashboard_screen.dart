import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

// Model untuk merepresentasikan sebuah item chat
class Chat {
  final String name;
  final String message;
  final String time;
  final String avatarUrl;

  Chat({
    required this.name,
    required this.message,
    required this.time,
    required this.avatarUrl,
  });
}

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  // Data dummy untuk daftar chat dengan avatar kosong
  final List<Chat> dummyData = [
    Chat(
      name: "MOLA PROJEK",
      message: "Laporan mana",
      time: "15:30",
      avatarUrl: "",
    ),
    Chat(name: "Rofik", message: "8-2!", time: "14:45", avatarUrl: ""),
    Chat(name: "Akmal", message: "REMONTADA!", time: "13:20", avatarUrl: ""),
    Chat(name: "Proyek Tim", message: "Kerkom.", time: "11:05", avatarUrl: ""),
    Chat(name: "Adam", message: "Dimana?", time: "Sekarang", avatarUrl: ""),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'WhatsApp Lite',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color(0xFF075E54),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.white),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.more_vert, color: Colors.white),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(
              Icons.account_circle,
              color: Colors.white,
              size: 28,
            ),
            onPressed: () {
              context.go('/profile');
            },
            tooltip: 'Profil',
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: dummyData.length,
        itemBuilder: (context, i) {
          final chat = dummyData[i];
          final bool hasAvatar = chat.avatarUrl.isNotEmpty;

          return Column(
            children: <Widget>[
              const Divider(height: 10.0),
              ListTile(
                leading: CircleAvatar(
                  radius: 25,
                  backgroundColor: Colors
                      .blueGrey[200], // Warna background untuk placeholder
                  backgroundImage: hasAvatar
                      ? NetworkImage(chat.avatarUrl)
                      : null,
                  child: !hasAvatar
                      ? const Icon(
                          Icons.person, // Ikon placeholder
                          color: Colors.white,
                          size: 30,
                        )
                      : null,
                ),
                title: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    Text(
                      chat.name,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text(
                      chat.time,
                      style: const TextStyle(
                        color: Colors.grey,
                        fontSize: 14.0,
                      ),
                    ),
                  ],
                ),
                subtitle: Container(
                  padding: const EdgeInsets.only(top: 5.0),
                  child: Text(
                    chat.message,
                    style: const TextStyle(color: Colors.grey, fontSize: 15.0),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                onTap: () {
                  // Aksi ketika chat di-tap
                },
              ),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Aksi untuk memulai chat baru
        },
        backgroundColor: const Color(0xFF25D366),
        child: const Icon(Icons.chat, color: Colors.white),
      ),
    );
  }
}
