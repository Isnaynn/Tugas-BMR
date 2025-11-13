import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:projecttanggal6/components/custom_card.dart';
import 'package:projecttanggal6/components/icon_card.dart';
import 'package:projecttanggal6/constants.dart';
import 'result_page.dart';
import 'package:projecttanggal6/components/bottom_button.dart';
import 'package:projecttanggal6/components/round_icon_button.dart';
import 'package:projecttanggal6/calculator.dart';

// Enum untuk mendefinisikan jenis kelamin yang bisa dipilih
enum Gender { male, female }

class InputPage extends StatefulWidget {
  const InputPage({super.key});

  @override
  State<InputPage> createState() => _InputPageState();
}

class _InputPageState extends State<InputPage> {
  // Variabel untuk menyimpan pilihan gender, tinggi, berat, dan umur
  Gender? selectedGender;
  int height = 170;
  int weight = 60;
  int age = 25;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('BMR CALCULATOR'),
        backgroundColor: kPrimaryColor,
        centerTitle: true,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Bagian 1: Pilihan jenis kelamin (Male / Female)
          Expanded(
            child: Row(
              children: [
                Expanded(
                  child: CustomCard(
                    // Jika gender yang dipilih male, beri efek warna berbeda
                    colour: selectedGender == Gender.male
                        ? kPrimaryColor.withOpacity(0.3)
                        : kCardColor,
                    cardChild: const IconCard(
                        icon: FontAwesomeIcons.mars, label: 'MALE'),
                    onPress: () {
                      setState(() {
                        selectedGender = Gender.male;
                      });
                    },
                  ),
                ),
                Expanded(
                  child: CustomCard(
                    colour: selectedGender == Gender.female
                        ? kPrimaryColor.withOpacity(0.3)
                        : kCardColor,
                    cardChild: const IconCard(
                        icon: FontAwesomeIcons.venus, label: 'FEMALE'),
                    onPress: () {
                      setState(() {
                        selectedGender = Gender.female;
                      });
                    },
                  ),
                ),
              ],
            ),
          ),

          // Bagian 2: Pengaturan tinggi badan dengan Slider
          Expanded(
            child: CustomCard(
              colour: kCardColor,
              cardChild: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('HEIGHT', style: kLabelStyle),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      // Menampilkan nilai tinggi dalam angka
                      Text(height.toString(), style: kInputNumberStyle),
                      const Text(' cm', style: kLabelStyle),
                    ],
                  ),
                  // Slider untuk mengubah tinggi
                  Slider(
                    value: height.toDouble(),
                    min: 100.0,
                    max: 220.0,
                    activeColor: kPrimaryColor,
                    inactiveColor: const Color(0xFF8D8E98),
                    onChanged: (double newValue) {
                      setState(() {
                        height = newValue.round();
                      });
                    },
                  ),
                ],
              ),
            ),
          ),

          // Bagian 3: Pengaturan berat badan dan usia
          Expanded(
            child: Row(
              children: [
                // Kolom untuk berat badan
                Expanded(
                  child: CustomCard(
                    colour: kCardColor,
                    cardChild: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text('WEIGHT', style: kLabelStyle),
                        Text(weight.toString(), style: kInputNumberStyle),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // Tombol (-) untuk mengurangi berat
                            RoundIconButton(
                              icon: FontAwesomeIcons.minus,
                              onPressed: () {
                                setState(() {
                                  if (weight > 1) weight--;
                                });
                              },
                            ),
                            const SizedBox(width: 10.0),
                            // Tombol (+) untuk menambah berat
                            RoundIconButton(
                              icon: FontAwesomeIcons.plus,
                              onPressed: () {
                                setState(() {
                                  weight++;
                                });
                              },
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                ),
                // Kolom untuk usia
                Expanded(
                  child: CustomCard(
                    colour: kCardColor,
                    cardChild: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text('AGE', style: kLabelStyle),
                        Text(age.toString(), style: kInputNumberStyle),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // Tombol (-) untuk mengurangi usia
                            RoundIconButton(
                              icon: FontAwesomeIcons.minus,
                              onPressed: () {
                                setState(() {
                                  if (age > 1) age--;
                                });
                              },
                            ),
                            const SizedBox(width: 10.0),
                            // Tombol (+) untuk menambah usia
                            RoundIconButton(
                              icon: FontAwesomeIcons.plus,
                              onPressed: () {
                                setState(() {
                                  age++;
                                });
                              },
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Bagian 4: Tombol "CALCULATE" di bagian bawah layar
          BottomButton(
            buttonTitle: 'CALCULATE',
            onTap: () {
              // Jika gender belum dipilih, jangan lanjut
              if (selectedGender == null) return;

              // Membuat objek kalkulator BMR dengan data input pengguna
              final calc = BmrCalculator(
                weightKg: weight.toDouble(),
                heightCm: height.toDouble(),
                age: age,
                gender:
                    selectedGender == Gender.male ? 'male' : 'female',
              );

              // Navigasi ke halaman hasil perhitungan
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ResultPage(
                    bmrResult: calc.calculateBMR(),
                    tdeeResults: calc.calculateTDEEByActivity(),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
