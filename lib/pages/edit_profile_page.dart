// lib/pages/edit_profile_page.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EditProfilePage extends StatelessWidget {
  const EditProfilePage({super.key});

  // Widget pembantu untuk kolom input
  Widget _buildTextField({required String label, required String initialValue}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 20.0),
      child: TextFormField(
        initialValue: initialValue,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          filled: true,
          fillColor: Colors.grey[50],
          contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Profile'),
        backgroundColor: Colors.orange,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            // Header Form
            Container(
              padding: const EdgeInsets.all(20.0),
              width: double.infinity,
              color: Colors.orange,
              child: const Text(
                'Ubah Informasi Pribadi Anda',
                style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white),
              ),
            ),
            
            const SizedBox(height: 20),

            // Bidang Input
            _buildTextField(
              label: 'Nama Lengkap',
              initialValue: 'Feidinata Artandi',
            ),
            _buildTextField(
              label: 'Email',
              initialValue: 'feidi.nata@email.com',
            ),
            _buildTextField(
              label: 'Nomor Telepon',
              initialValue: '+62 812 3456 7890',
            ),
            _buildTextField(
              label: 'Lokasi',
              initialValue: 'Purbalingga, Indonesia',
            ),
            _buildTextField(
              label: 'Deskripsi Singkat',
              initialValue: 'Suka Nasi Goreng',
            ),
            
            const SizedBox(height: 30),

            // Tombol "Simpan" (Sesuai Ketentuan Tugas: Menggunakan Get.back())
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    // KETENTUAN: Mengembalikan pengguna ke ProfilePage menggunakan Get.back()
                    Get.back();
                  },
                  icon: const Icon(Icons.save, color: Colors.white),
                  label: const Text(
                    'Simpan Perubahan',
                    style: TextStyle(fontSize: 18, color: Colors.white),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green, // Warna kontras untuk Simpan
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
