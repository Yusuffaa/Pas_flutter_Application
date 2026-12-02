import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 55,
              child: Icon(
                Icons.person,
                size: 55,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Yusuf Akbar At Taufiq',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              '11 PPLG 3 / SMK RUS Kudus',
              style: TextStyle(
                color: Colors.grey,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 16),
            const Card(
              elevation: 2,
              child: Padding(
                padding: EdgeInsets.all(14),
                child: Text(
                  'Student | SMK RUS KUDUS | PPLG — my life my rules.',
                  textAlign: TextAlign.center,
                  style: TextStyle(height: 1.4),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Card(
              elevation: 2,
              child: Column(
                children: const [
                  ListTile(
                    leading: Icon(Icons.school, color: Colors.black),
                    title: Text('Jurusan'),
                    subtitle: Text('Pengembangan Perangkat Lunak dan Gim (PPLG)'),
                  ),
                  Divider(height: 1),
                  ListTile(
                    leading: Icon(Icons.class_, color: Colors.black),
                    title: Text('Kelas'),
                    subtitle: Text('11 PPLG 3'),
                  ),
                  Divider(height: 1),
                  ListTile(
                    leading: Icon(Icons.location_city, color: Colors.black),
                    title: Text('Sekolah'),
                    subtitle: Text('SMK RUS Kudus'),
                  ),
                  Divider(height: 1),
                  ListTile(
                    leading: Icon(Icons.star, color: Colors.black),
                    title: Text('Motto'),
                    subtitle: Text('my life my rules'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
