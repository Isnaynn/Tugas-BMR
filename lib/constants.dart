import 'package:flutter/material.dart';

// (1) Warna utama yang digunakan di seluruh aplikasi
const kPrimaryColor = Color(0xFF0A58A6); // Biru tua, seperti tema header calculator.net

// (2) Warna latar belakang utama aplikasi
const kScaffoldBackgroundColor = Color(0xFFF7F7F7); // Abu terang untuk tampilan bersih

// (3) Warna dasar untuk card/container
const kCardColor = Colors.white;

// (4) Warna aksen hijau (bisa digunakan untuk highlight atau tombol tertentu)
const kAccentGreen = Color(0xFF6AA84F);

// (5) Warna teks utama (hitam keabu-abuan)
const kTextColor = Color(0xFF0E0E0E);

// -------------------------
// (6) Konstanta ukuran umum
// -------------------------
const double kBottomContainerHeight = 70.0; // Tinggi standar untuk tombol bawah (BottomButton)

// -------------------------
// (7) Gaya teks global
// -------------------------

// (8) Gaya teks untuk judul utama
const kTitleStyle = TextStyle(
  fontSize: 28.0,
  fontWeight: FontWeight.bold,
  color: kTextColor,
);

// (9) Gaya teks untuk label seperti “Weight”, “Height”, dll.
const kLabelStyle = TextStyle(
  fontSize: 16.0,
  color: Color(0xFF4A4A4A),
);

// (10) Gaya teks untuk angka input pengguna
const kInputNumberStyle = TextStyle(
  fontSize: 20.0,
  fontWeight: FontWeight.w700,
  color: kTextColor,
);

// (11) Gaya teks untuk header hasil (misalnya “Daily Calorie Needs”)
const kResultHeaderStyle = TextStyle(
  fontSize: 20.0,
  fontWeight: FontWeight.bold,
  color: kPrimaryColor,
);

// (12) Gaya teks untuk angka besar hasil BMR
const kBmrNumberStyle = TextStyle(
  fontSize: 40.0,
  fontWeight: FontWeight.bold,
  color: kTextColor,
);

// (13) Gaya teks kecil, biasanya untuk catatan atau informasi tambahan
const kSmallNoteStyle = TextStyle(
  fontSize: 12.0,
  color: Color(0xFF666666),
);
