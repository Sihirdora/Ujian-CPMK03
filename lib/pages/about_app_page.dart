// lib/pages/about_app_page.dart
import 'package:flutter/material.dart';

class AboutAppPage extends StatelessWidget {
  const AboutAppPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tentang Aplikasi'),
        backgroundColor: Colors.teal,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            // Icon atau Logo Aplikasi (Gunakan ikon Flutter sebagai placeholder)
            Center(
              child: Icon(
                Icons.phone_android, // Ganti dengan ikon yang sesuai
                size: 80,
                color: Colors.teal[700],
              ),
            ),
            const SizedBox(height: 10),

            // Nama Aplikasi
            const Center(
              child: Text(
                'Ujian CPMK03 Paket 5',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
            ),
            const SizedBox(height: 5),
            
            // Versi
            Center(
              child: Text(
                'Versi 1.0.0 (Build 1)',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey[600],
                ),
              ),
            ),

            const Divider(height: 40, thickness: 1),

            // Deskripsi Aplikasi
            const Text(
              'Deskripsi Singkat:',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Aplikasi statis ini dibuat sebagai bagian dari tugas dasar Flutter untuk mendemonstrasikan kemampuan navigasi antar halaman menggunakan manajemen rute GetX.',
              style: TextStyle(fontSize: 16),
              textAlign: TextAlign.justify,
            ),
            
            const SizedBox(height: 20),

            // Fitur Utama
            const Text(
              'Fitur yang Diimplementasikan:',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            _buildFeatureItem('Navigasi Dasar: Get.toNamed() untuk perpindahan halaman.'),
            _buildFeatureItem('Kembali ke Halaman Sebelumnya: Get.back() digunakan pada halaman Edit Profile.'),
            _buildFeatureItem('Pengaturan Rute Terpusat: Semua rute didefinisikan dalam `GetMaterialApp`.'),
            _buildFeatureItem('Lima Halaman Statis: Home, Profile, Edit Profile, Friends List, dan About App.'),

            const SizedBox(height: 30),

            // Informasi Pengembang
            Center(
              child: Text(
                'Dikembangkan untuk Tujuan Memenuhi Ujian CPMK03',
                style: TextStyle(
                  fontSize: 14,
                  fontStyle: FontStyle.italic,
                  color: Colors.teal[400],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget pembantu untuk item fitur
  Widget _buildFeatureItem(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4.0, left: 10.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('• ', style: TextStyle(fontSize: 16, color: Colors.teal)),
          Expanded(
            child: Text(text, style: const TextStyle(fontSize: 16)),
          ),
        ],
      ),
    );
  }
}
