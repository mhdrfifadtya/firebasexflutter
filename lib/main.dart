import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

// Import halaman sesuai folder yang benar
import 'pages/login_page.dart';
import 'pages/home_page.dart';
import 'pages/profile_page.dart';
import 'pages/berita_list_page.dart';
import 'pages/register_page.dart'; 
import 'pages/berita_detail_page.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Inisialisasi Firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Portal Berita",

      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),

      // Routing utama
      initialRoute: "/",
      routes: {
        "/": (context) => const LoginPage(),
        "/home": (context) => HomePage(),
        "/profile": (context) => ProfilePage(),
        "/news": (context) => const BeritaListPage(),
        "/register": (context) => const RegisterPage(),
        "/detail-berita": (context) => const BeritaDetailPage(),
      },
    );
  }
}
