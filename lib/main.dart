import 'package:flutter/material.dart';
import 'pages/input_page.dart';
import 'constants.dart';

// (1) Titik awal aplikasi Flutter
void main() {
  runApp(const BmrApp()); // Jalankan widget utama bernama BmrApp
}

// (2) Widget utama aplikasi
class BmrApp extends StatelessWidget {
  const BmrApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // (3) Judul aplikasi (hanya muncul di task manager Android)
      title: 'BMR Calculator',

      // (4) Hilangkan label “Debug” di pojok kanan atas
      debugShowCheckedModeBanner: false,

      // (5) Tema aplikasi (menggunakan tema dasar dark lalu disesuaikan)
      theme: ThemeData.dark().copyWith(
        primaryColor: kPrimaryColor, // warna utama (misalnya untuk AppBar)
        scaffoldBackgroundColor: kScaffoldBackgroundColor, // warna background utama
        textTheme: ThemeData.dark()
            .textTheme
            .apply(bodyColor: kTextColor), // warna teks di seluruh app
      ),

      // (6) Halaman pertama saat aplikasi dijalankan
      home: const InputPage(),
    );
  }
}
