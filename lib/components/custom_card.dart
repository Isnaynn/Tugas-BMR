import 'package:flutter/material.dart';

// Kelas CustomCard adalah widget kustom (StatelessWidget)
// yang digunakan untuk membuat kartu (card) dengan warna, isi, dan aksi sentuh (onPress) yang dapat disesuaikan.
class CustomCard extends StatelessWidget {
  final Color colour; // Warna latar belakang kartu
  final Widget? cardChild; // Widget yang akan ditampilkan di dalam kartu
  final VoidCallback? onPress; // Fungsi yang akan dijalankan saat kartu ditekan

  // Konstruktor widget yang memerlukan parameter warna (colour)
  // serta parameter opsional cardChild dan onPress
  const CustomCard({super.key, required this.colour, this.cardChild, this.onPress});

  @override
  Widget build(BuildContext context) {
    // GestureDetector digunakan untuk mendeteksi interaksi pengguna seperti tap.
    return GestureDetector(
      onTap: onPress, // Jika onPress diisi, fungsi tersebut akan dijalankan saat kartu ditekan
      child: Container(
        child: cardChild, // Menampilkan widget anak (isi kartu) yang diberikan dari luar
        margin: const EdgeInsets.all(15.0), // Memberikan jarak di sekitar kartu
        decoration: BoxDecoration(
          color: colour, // Menerapkan warna latar belakang kartu
          borderRadius: BorderRadius.circular(10.0), // Membuat sudut kartu membulat
        ),
      ),
    );
  }
}
