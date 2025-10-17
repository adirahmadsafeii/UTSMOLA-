import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'login_screen.dart';
import 'registration_screen.dart';
import 'dashboard_screen.dart';
import 'profile_screen.dart'; // Import file profile_screen.dart

void main() {
  runApp(const MyApp());
}

// Konfigurasi GoRouter
final GoRouter _router = GoRouter(
  initialLocation: '/login',
  routes: <RouteBase>[
    GoRoute(
      path: '/login',
      builder: (BuildContext context, GoRouterState state) {
        return const LoginScreen();
      },
    ),
    GoRoute(
      path: '/register',
      builder: (BuildContext context, GoRouterState state) {
        return const RegistrationScreen();
      },
    ),
    GoRoute(
      path: '/dashboard',
      builder: (BuildContext context, GoRouterState state) {
        return const DashboardScreen();
      },
    ),
    // Tambahkan rute untuk profile screen
    GoRoute(
      path: '/profile',
      builder: (BuildContext context, GoRouterState state) {
        return const ProfileScreen();
      },
    ),
  ],
);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Flutter WhatsApp Clone',
      theme: ThemeData(
        primaryColor: const Color(0xFF075E54), // Warna utama WhatsApp
        hintColor: const Color(0xFF25D366), // Warna aksen WhatsApp
        visualDensity: VisualDensity.adaptivePlatformDensity,
        scaffoldBackgroundColor: const Color(0xFFECE5DD), // Warna background chat
      ),
      routerConfig: _router,
      debugShowCheckedModeBanner: false,
    );
  }
}
