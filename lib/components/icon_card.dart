import 'package:flutter/material.dart';
import '../constants.dart';

// Kelas IconCard adalah widget stateless yang menampilkan sebuah ikon dan label teks di bawahnya.
class IconCard extends StatelessWidget {
  final IconData icon; // Jenis ikon yang akan ditampilkan
  final String label;  // Teks label yang menjelaskan ikon

  // Konstruktor IconCard: menerima data ikon dan label dari luar
  const IconCard({super.key, required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center, // Menyusun elemen di tengah secara vertikal
      children: [
        // Menampilkan ikon utama dengan ukuran besar dan warna dari kTextColor (konstanta)
        Icon(icon, size: 80.0, color: kTextColor),

        // Memberi jarak vertikal antara ikon dan teks
        const SizedBox(height: 15.0),

        // Menampilkan teks label di bawah ikon
        Text(
          label,
          style: kLabelStyle, // Menggunakan gaya teks dari constants.dart
        ),
      ],
    );
  }
}
