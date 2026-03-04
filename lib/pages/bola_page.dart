import 'package:flutter/material.dart';
import 'dart:math';

class BolaPage extends StatefulWidget {
  const BolaPage({super.key});

  @override
  State<BolaPage> createState() => _BolaPageState();
}

class _BolaPageState extends State<BolaPage> {
  final TextEditingController _radiusController = TextEditingController();
  double? _volume;

  void _hitungVolume() {
    setState(() {
      double? radius = double.tryParse(_radiusController.text);
      if (radius != null) {
        _volume = (4 / 3) * pi * pow(radius, 3);
      } else {
        _volume = null;
      }
    });
  }

  @override
  void dispose() {
    _radiusController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Volume Bola', style: TextStyle(fontFamily: 'Nunito', fontWeight: FontWeight.bold, fontSize: 20, color: Colors.white)),
        backgroundColor: const Color(0xFFA76D5E), 
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const SizedBox(height: 10),
            // Visualisasi Bola
            Container(
              height: 150,
              width: 150,
              decoration: BoxDecoration(
                color: const Color(0xFFA76D5E).withValues(alpha: 0.2), 
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: const Color(0xFF846044), width: 2), 
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 10,
                    offset: Offset(0, 5),
                  ),
                ],
              ),
              child: const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                Icon(
                  Icons.sports_basketball,
                  size: 80,
                  color: Color(0xFFA76D5E),
                ),
              SizedBox(height: 20),
              Text(
              "4/3 × π × r³",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Color(0xFF846044),
              ),
            ),
              ],
              ),
            ),
           const SizedBox(height: 20),
            TextField(
              controller: _radiusController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Jari-jari (r)',
                border: OutlineInputBorder(),
                suffixText: 'cm',
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _hitungVolume,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFA76D5E), 
                foregroundColor: Colors.white,
                padding:
                    const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              child: const Text(
                'Hitung Volume',
                style: TextStyle(fontSize: 18, color: Colors.white),
              ),
            ),
            const SizedBox(height: 30),
            if (_volume != null)
              Card(
                color: Color(0xFFA76D5E).withValues(alpha: 0.2), 
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      const Text(
                        'Hasil Perhitungan',
                        style: TextStyle(
                            fontSize: 18, 
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF846044)), 
                      ),
                      const Divider(color:Color.fromARGB(255, 184, 145, 116)),
                      const SizedBox(height: 10),
                      Text(
                        'Volume: ${_volume!.toStringAsFixed(2)} cm³',
                        style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF846044)), 
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}