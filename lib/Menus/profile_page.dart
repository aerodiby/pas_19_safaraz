import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F3E9),
      appBar: AppBar(
        title: const Text("Profil Developer"),
        backgroundColor: const Color(0xFF4E342E),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Card(
            color: Colors.white,
            elevation: 3,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Color(0xFF5D4037),
                      shape: BoxShape.circle,
                    ),
                    child: const CircleAvatar(
                      radius: 65,
                      backgroundImage: NetworkImage(
                        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQKUkNfKj9CQUQZLaqM_U0UxEK-8MK42SXKg5hPTde4lw&s=10'
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Mohammad Safaraz Lasono',
                    style: TextStyle(
                      fontSize: 22, 
                      fontWeight: FontWeight.bold, 
                      color: Color(0xFF4E342E)
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: const Color(0xFFEFEBE9), 
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.brown[300]!),
                    ),
                    child: const Text(
                      '11 PPLG 1 • Absen 19',
                      style: TextStyle(color: Color(0xFF5D4037), fontWeight: FontWeight.bold),
                    ),
                  ),
                  
                  const SizedBox(height: 24),
                  const Divider(color: Colors.brown),
                  
                  ListTile(
                    leading: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.brown[50],
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(Icons.school, color: Color(0xFF5D4037)),
                    ),
                    title: const Text("Sekolah"),
                    subtitle: const Text("SMK Raden Umar Said Kudus"),
                  ),
                  ListTile(
                    leading: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.brown[50],
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(Icons.computer, color: Color(0xFF5D4037)),
                    ),
                    title: const Text("Role"),
                    subtitle: const Text("Game & Mobile Developer"),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}