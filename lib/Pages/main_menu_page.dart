import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_19_safaraz/Controllers/main_menu_controller.dart';

class MainMenuPage extends StatelessWidget {
  MainMenuPage({super.key});

  final mainMenuCtr = Get.put(MainMenuController());

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        backgroundColor: const Color(0xFFF7F3E9),
        body: IndexedStack(
          index: mainMenuCtr.selectedIndex.value,
          children: mainMenuCtr.listpages,
        ),
        bottomNavigationBar: BottomNavigationBar(
          backgroundColor: Colors.white,
          selectedItemColor: const Color(0xFF5D4037), // Coklat saat dipilih
          unselectedItemColor: Colors.brown[300], // Krem coklat
          onTap: mainMenuCtr.changePage,
          currentIndex: mainMenuCtr.selectedIndex.value,
          elevation: 10,
          type: BottomNavigationBarType.fixed,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.restaurant_menu), label: "Menu"),
            BottomNavigationBarItem(icon: Icon(Icons.sports_soccer), label: "Liga"),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profil"),
          ]
        ),
      ),
    );
  }
}