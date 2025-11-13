import 'package:flutter/material.dart';
import 'package:projecttanggal6/components/custom_card.dart';
import 'package:projecttanggal6/constants.dart';
import 'package:projecttanggal6/components/bottom_button.dart';

// Halaman untuk menampilkan hasil perhitungan BMR dan TDEE
class ResultPage extends StatelessWidget {
  final double bmrResult;               // Nilai hasil perhitungan BMR
  final Map<String, double> tdeeResults; // Map berisi hasil TDEE berdasarkan level aktivitas

  // Konstruktor menerima hasil BMR dan TDEE dari halaman sebelumnya
  const ResultPage(
      {super.key, required this.bmrResult, required this.tdeeResults});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('YOUR RESULT'),
        backgroundColor: kPrimaryColor,
        centerTitle: true,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Bagian judul "BMR Result"
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(15.0),
              alignment: Alignment.bottomLeft,
              child: const Text(
                'BMR Result',
                style: kTitleStyle,
              ),
            ),
          ),

          // Bagian utama berisi hasil perhitungan
          Expanded(
            flex: 5,
            child: Container(
              margin: const EdgeInsets.all(15.0),
              padding: const EdgeInsets.all(20.0),
              decoration: BoxDecoration(
                color: kCardColor,
                borderRadius: BorderRadius.circular(10.0),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Menampilkan nilai BMR dalam kalori per hari
                  Text(
                    '${bmrResult.toStringAsFixed(0)} Calories/day',
                    style: kBmrNumberStyle,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20.0),

                  // Judul untuk tabel kebutuhan kalori berdasarkan aktivitas
                  const Text(
                    'Daily Calorie Needs Based on Activity Level',
                    style: kResultHeaderStyle,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 15.0),

                  // Daftar hasil TDEE (aktivitas dan kebutuhan kalori)
                  Expanded(
                    child: ListView(
                      // Mengubah setiap entry dari Map menjadi baris teks
                      children: tdeeResults.entries.map((entry) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4.0),
                          child: Row(
                            mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                            children: [
                              // Nama aktivitas (misal: Sedentary, Active, dsb)
                              Expanded(
                                child: Text(
                                  entry.key,
                                  style: kLabelStyle,
                                ),
                              ),
                              // Jumlah kalori yang dibutuhkan
                              Text(
                                '${entry.value.toStringAsFixed(0)} cal/day',
                                style: kLabelStyle.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Tombol untuk kembali ke halaman input agar bisa menghitung ulang
          BottomButton(
            buttonTitle: 'RE-CALCULATE',
            onTap: () {
              Navigator.pop(context); // Kembali ke halaman sebelumnya
            },
          ),
        ],
      ),
    );
  }
}
