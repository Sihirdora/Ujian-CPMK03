import 'package:flutter/material.dart';
import 'package:get/get.dart';

// Import semua halaman yang sudah kita buat
import 'pages/home_page.dart';
import 'pages/profile_page.dart';
import 'pages/edit_profile_page.dart';
import 'pages/friends_list_page.dart';
import 'pages/about_app_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // KETENTUAN: Gunakan GetMaterialApp
    return GetMaterialApp(
      title: 'Tugas Flutter GetX',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      
      // Definisikan halaman awal (home)
      initialRoute: '/', 

      // KETENTUAN: Definisikan rutenya menggunakan Get.routes
      getPages: [
        GetPage(name: '/', page: () => const HomePage()),
        GetPage(name: '/profile', page: () => const ProfilePage()),
        GetPage(name: '/editProfile', page: () => const EditProfilePage()),
        GetPage(name: '/friends', page: () => const FriendsListPage()),
        GetPage(name: '/about', page: () => const AboutAppPage()),
      ],
    );
  }
}