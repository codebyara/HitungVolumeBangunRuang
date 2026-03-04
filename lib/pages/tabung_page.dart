import 'dart:math';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class TabungPage extends StatefulWidget {
  const TabungPage({super.key});

  @override
  State<TabungPage> createState() => _TabungPageState();
}

class _TabungPageState extends State<TabungPage> {
  final TextEditingController _radiusController = TextEditingController();
  final TextEditingController _tinggiController = TextEditingController();
  double? _volume;

  void _hitungVolume() {
    setState(() {
      double? radius = double.tryParse(_radiusController.text);
      double? tinggi = double.tryParse(_tinggiController.text);
      
      if (radius != null && tinggi != null) {
        _volume = pi * (radius * radius) * tinggi;
      } else {
        _volume = null;
      }
    });
  }

  @override
  void dispose() {
    _radiusController.dispose();
    _tinggiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Volume Tabung', style:TextStyle(fontFamily:'Nunito',fontWeight: FontWeight.bold,fontSize:20 ,color: Colors.white)),
        backgroundColor: Color(0xFF98A086), 
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const SizedBox(height: 10),
            // Visualisasi Tabung
            Container(
              height: 150,
              width: 150,
              decoration: BoxDecoration(
                color: const Color(0xFF98A086).withValues(alpha: 0.2), 
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: const Color(0xFF98A086), width: 2), 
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
                    FontAwesomeIcons.database,
                    size: 80,
                    color: Color.fromARGB(255, 109, 115, 94), 
                  ),
                  SizedBox(height: 10),
                  Text(
                    "π x r² x t",
                    style: TextStyle(
                      color: Color.fromARGB(255, 109, 115, 94),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
            TextField(
              controller: _radiusController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Jari-jari (r)',
                border: OutlineInputBorder(),
                suffixText: 'cm',
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _tinggiController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Tinggi (t)',
                border: OutlineInputBorder(),
                suffixText: 'cm',
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _hitungVolume,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF98A086), 
                foregroundColor: Colors.white,
                padding:
                    const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: const Text(
                'Hitung Volume',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 30),
            if (_volume != null)
              Card(
                color: const Color.fromARGB(255, 169, 176, 154).withValues(alpha: 0.2), // 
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
                            color: Color.fromARGB(255, 109, 115, 94)), 
                      ),
                      const Divider(color: Color.fromARGB(255, 109, 115, 94)),
                      const SizedBox(height: 10),
                      Text(
                        'Volume: ${_volume!.toStringAsFixed(2)} cm³',
                        style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Color.fromARGB(255, 109, 115, 94)), 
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