import 'package:flutter/material.dart';

// Widget kustom berbentuk tombol bulat dengan ikon di dalamnya.
class RoundIconButton extends StatelessWidget {
  final IconData icon;         // Ikon yang akan ditampilkan di dalam tombol
  final VoidCallback onPressed; // Fungsi yang dijalankan saat tombol ditekan

  // Konstruktor: menerima ikon dan aksi onPressed dari luar
  const RoundIconButton({super.key, required this.icon, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return RawMaterialButton(
      // Ikon di tengah tombol
      child: Icon(icon, color: Colors.white),

      // Aksi ketika tombol ditekan
      onPressed: onPressed,

      // Menghapus bayangan (elevation)
      elevation: 0.0,

      // Menentukan ukuran tetap tombol (lebar dan tinggi 56 piksel)
      constraints: const BoxConstraints.tightFor(
        width: 56.0,
        height: 56.0,
      ),

      // Bentuk tombol: lingkaran penuh
      shape: const CircleBorder(),

      // Warna latar belakang tombol
      fillColor: const Color(0xFF4C4F5E),
    );
  }
}
