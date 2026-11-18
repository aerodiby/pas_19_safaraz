import 'package:flutter/material.dart';
import 'package:pas_19_safaraz/Components/custom_profile_component.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B141A),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const CustomProfileComponent(
              name: 'Mohammad Safaraz Lasono',
              statusNote: '11 PPLG 1/ 19',
              imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQKUkNfKj9CQUQZLaqM_U0UxEK-8MK42SXKg5hPTde4lw&s=10',
            ),

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}