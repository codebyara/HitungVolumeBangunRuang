import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'kubus_page.dart';
import 'tabung_page.dart';
import 'bola_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 247, 235, 218), 
      appBar: AppBar(
        title: const Text('Jelajah Volume Bangun Ruang', style: TextStyle(fontFamily: 'Nunito',fontSize:20 ,fontWeight: FontWeight.bold, color: Colors.white)),
        centerTitle: true,
        backgroundColor: const Color(0xFF846044) 
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Bangun mana yang ingin kamu jelajahi?',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              _buildMenuCard(
                context,
                title: 'Kubus',
                icon: FontAwesomeIcons.cube,
                color: const Color(0xFFC4A071), 
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const KubusPage()),
                ),
              ),
              const SizedBox(height: 16),
              _buildMenuCard(
                context,
                title: 'Tabung',
                icon: FontAwesomeIcons.database,
                color: const Color(0xFF98A086), 
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const TabungPage()),
                ),
              ),
              const SizedBox(height: 16),
              _buildMenuCard(
                context,
                title: 'Bola',
                icon: Icons.sports_basketball,
                color: const Color(0xFFA76D5E), // Dusty Rose
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const BolaPage()),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMenuCard(BuildContext context,
      {required String title,
      required IconData icon,
      required Color color,
      required VoidCallback onTap}) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          padding: const EdgeInsets.all(20),
          width: double.infinity,
          height: 100,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: color.withValues(alpha: 0.3),
                blurRadius: 20,
                offset: const Offset(0, 6),
              ),
            ],
            gradient: LinearGradient(
              colors: [
                color.withValues(alpha: 0.8), 
                color, 
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              stops: const [0.0, 1.0],
            ),
          ),
          child: Row(
            children: [
              Icon(icon, size: 50, color: Colors.white),
              const SizedBox(width: 20),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const Spacer(),
              const Icon(Icons.arrow_forward_ios, color: Colors.white),
            ],
          ),
        ),
      ),
    );
  }
}