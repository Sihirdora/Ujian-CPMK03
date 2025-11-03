// lib/pages/profile_page.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  // Widget pembantu untuk menampilkan detail profil
  Widget _buildProfileInfo(IconData icon, String title, String subtitle) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.green, size: 28),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold),
                ),
                Text(
                  subtitle,
                  style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                ),
                const Divider(height: 10),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile Pengguna'),
        backgroundColor: Colors.green,
        elevation: 0, // Hilangkan shadow AppBar
      ),
      body: SingleChildScrollView(
        child: Column(
          children: <Widget>[
            // Bagian Header Profil
            Container(
              color: Colors.green,
              padding: const EdgeInsets.all(20.0),
              width: double.infinity,
              child: Column(
                children: [
                  const CircleAvatar(
                    radius: 60,
                    // Gambar profil statis, gunakan placeholder atau aset
                    backgroundImage: NetworkImage(
                        'https://placehold.co/120x120/50C878/white?text=User'), 
                    backgroundColor: Colors.white,
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Feidinata Artandi',
                    style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.white),
                  ),
                  const Text(
                    'Suka Nasi Goreng',
                    style: TextStyle(fontSize: 16, color: Colors.white70),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 20),

            // Bagian Informasi Detail
            _buildProfileInfo(
              Icons.email,
              'Email',
              'feidi.nata@email.com',
            ),
            _buildProfileInfo(
              Icons.phone,
              'Telepon',
              '+62 812 3456 7890',
            ),
            _buildProfileInfo(
              Icons.location_on,
              'Lokasi',
              'Purbalingga, Indonesia',
            ),
            _buildProfileInfo(
              Icons.calendar_today,
              'Bergabung Sejak',
              'November 2025',
            ),

            const SizedBox(height: 30),

            // Link Navigasi (Sesuai Ketentuan Tugas)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                children: [
                  // Link ke EditProfilePage
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        // Gunakan Get.to()
                        Get.toNamed('/editProfile');
                      },
                      icon: const Icon(Icons.edit, color: Colors.white),
                      label: const Text('Edit Profile',
                          style: TextStyle(fontSize: 16, color: Colors.white)),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 15),
                  // Link ke FriendsListPage
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        // Gunakan Get.to()
                        Get.toNamed('/friends');
                      },
                      icon: const Icon(Icons.people, color: Colors.white),
                      label: const Text('Daftar Teman',
                          style: TextStyle(fontSize: 16, color: Colors.white)),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blueAccent,
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
