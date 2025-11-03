// lib/pages/friends_list_page.dart
import 'package:flutter/material.dart';

class FriendsListPage extends StatelessWidget {
  const FriendsListPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Daftar nama teman statis
    final List<Map<String, dynamic>> friends = [
      {'name': 'Budi Pratama', 'color': Colors.red},
      {'name': 'Citra Dewi', 'color': Colors.green},
      {'name': 'Ahmad Rauf', 'color': Colors.blue},
      {'name': 'Maya Sari', 'color': Colors.purple},
      {'name': 'Faisal Rahman', 'color': Colors.teal},
      {'name': 'Dina Anggraini', 'color': Colors.pink},
      {'name': 'Guntur Nugroho', 'color': Colors.orange},
      {'name': 'Hana Permata', 'color': Colors.cyan},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Teman'),
        backgroundColor: Colors.blueAccent,
        elevation: 0,
      ),
      body: ListView.builder(
        itemCount: friends.length,
        itemBuilder: (context, index) {
          final friend = friends[index];

          return Card(
            elevation: 2,
            margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            child: ListTile(
              contentPadding:
                  const EdgeInsets.symmetric(vertical: 5, horizontal: 15),
              
              // Avatar hanya menampilkan inisial
              leading: CircleAvatar(
                radius: 25,
                backgroundColor: friend['color'].withOpacity(0.2),
                child: Text(
                  friend['name'][0], // Huruf pertama nama
                  style: TextStyle(
                      color: friend['color'], fontWeight: FontWeight.bold),
                ),
              ),
              
              // Hanya menampilkan nama
              title: Text(
                friend['name'],
                style:
                    const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              
              // Menghilangkan subtitle (status & waktu) dan trailing (tombol send)
              
              onTap: () {
                // Tetap berikan feedback saat di-tap
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Anda memilih ${friend['name']}')),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
