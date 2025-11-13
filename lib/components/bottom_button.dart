import 'package:flutter/material.dart';
import '../constants.dart';

// Kelas BottomButton adalah widget kustom (StatelessWidget)
// yang digunakan untuk menampilkan tombol besar di bagian bawah layar.
// Tombol ini menerima dua parameter:
// - onTap: aksi yang dijalankan saat tombol ditekan
// - buttonTitle: teks yang tampil di dalam tombol
class BottomButton extends StatelessWidget {
  final VoidCallback onTap; // Fungsi callback yang akan dijalankan saat tombol ditekan
  final String buttonTitle; // Teks yang akan ditampilkan di dalam tombol

  // Konstruktor widget yang memerlukan dua parameter wajib: onTap dan buttonTitle
  const BottomButton({super.key, required this.onTap, required this.buttonTitle});

  @override
  Widget build(BuildContext context) {
    // Widget GestureDetector digunakan untuk mendeteksi interaksi pengguna,
    // seperti sentuhan (tap) pada area tombol.
    return GestureDetector(
      onTap: onTap, // Saat tombol ditekan, fungsi onTap akan dipanggil
      child: Container(
        // Container digunakan untuk mengatur tampilan tombol:
        // warna, ukuran, margin, dan teks di dalamnya.
        child: Center(
          // Center digunakan agar teks berada tepat di tengah tombol
          child: Text(
            buttonTitle, // Menampilkan teks dari parameter buttonTitle
            style: const TextStyle(
              fontSize: 25.0, // Ukuran huruf teks
              fontWeight: FontWeight.bold, // Gaya huruf tebal
            ),
          ),
        ),
        color: kPrimaryColor, // Warna tombol diambil dari konstanta di file constants.dart
        margin: const EdgeInsets.only(top: 10.0), // Jarak tombol dari atas sebesar 10 pixel
        width: double.infinity, // Lebar tombol memenuhi seluruh layar
        height: kBottomContainerHeight, // Tinggi tombol diatur berdasarkan konstanta
      ),
    );
  }
}
