import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tentang Aplikasi'),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Center(
              child: Column(
                children: [
                  const Icon(
                    Icons.bubble_chart,
                    size: 80,
                    color: Colors.blueAccent,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Gemini AI Chat App',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const Text(
                    'Versi 1.0.0',
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            ),

            const Divider(height: 40, thickness: 1),

            Text(
              'Deskripsi',
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text(
              'Aplikasi ini dibuat sebagai proyek UTS mata kuliah Pemrograman Mobile 2. ',
              textAlign: TextAlign.justify,
            ),

            const SizedBox(height: 25),

            Text(
              'Teknologi yang Digunakan',
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            _buildTechnologyItem(
              icon: Icons.api,
              title: 'Gemini API',
              subtitle:
                  'Didukung oleh Google AI Gemini, memungkinkan interaksi chat yang responsif dan cerdas.',
            ),
            _buildTechnologyItem(
              icon: Icons.mobile_friendly,
              title: 'Flutter Framework',
              subtitle:
                  'Dibangun menggunakan Google Flutter, memastikan aplikasi berjalan mulus di berbagai platform.',
            ),
            const SizedBox(height: 30),

            Center(
              child: Text(
                '© 2025 Febry Dian Nugraha - 23552011111.',
                style: const TextStyle(fontSize: 12, color: Colors.grey),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTechnologyItem({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.blueAccent, size: 24),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                  ),
                ),
                Text(subtitle, style: const TextStyle(color: Colors.black54)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
