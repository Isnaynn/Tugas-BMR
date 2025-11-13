class BmrCalculator {
  final double weightKg;  // (1) Menyimpan berat badan dalam kilogram
  final double heightCm;  // (2) Menyimpan tinggi badan dalam sentimeter
  final int age;          // (3) Menyimpan usia pengguna
  final String gender;    // (4) Menyimpan jenis kelamin ('male' atau 'female')

  BmrCalculator({
    required this.weightKg,
    required this.heightCm,
    required this.age,
    required this.gender,
  });

  /// Harris-Benedict (revised)
  double calculateBMR() {
    // (5) Menghitung BMR berdasarkan jenis kelamin menggunakan rumus Harris-Benedict revisi
    if (gender.toLowerCase() == 'male') {
      return 88.362 + (13.397 * weightKg) + (4.799 * heightCm) - (5.677 * age);
    } else {
      return 447.593 + (9.247 * weightKg) + (3.098 * heightCm) - (4.330 * age);
    }
  }

  /// Returns a map of activity label -> calories (TDEE) using common activity factors
  Map<String, double> calculateTDEEByActivity() {
    final bmr = calculateBMR(); // (6) Panggil fungsi BMR untuk mendapatkan nilai dasarnya

    // (7) Daftar faktor aktivitas umum beserta nilai pengalinya
    final Map<String, double> factors = {
      'Sedentary (little or no exercise)': 1.2,
      'Light exercise (1–3 times/week)': 1.375,
      'Moderate exercise (3–5 times/week)': 1.55,
      'Daily exercise or intense exercise 3–4 times/week': 1.725,
      'Intense exercise (6–7 times/week)': 1.9,
    };

    final Map<String, double> results = {}; // (8) Map kosong untuk menampung hasil TDEE
    factors.forEach((label, factor) {
      results[label] = bmr * factor; // (9) Hitung kebutuhan kalori per level aktivitas
    });

    return results; // (10) Kembalikan semua hasil dalam bentuk Map
  }

  /// human readable BMR string
  String bmrString() =>
      '${calculateBMR().toStringAsFixed(0)} Calories/day'; // (11) Mengembalikan nilai BMR sebagai teks yang rapi untuk ditampilkan di UI
}
