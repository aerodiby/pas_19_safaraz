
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
        body: IndexedStack(
          index: mainMenuCtr.selectedIndex.value,
          children: mainMenuCtr.listpages,
        ),
        bottomNavigationBar: BottomNavigationBar(
          onTap: mainMenuCtr.changePage,
          currentIndex: mainMenuCtr.selectedIndex.value,
          items: [
            BottomNavigationBarItem(icon: Icon(Icons.home_filled),label: "Home"),
            BottomNavigationBarItem(icon: Icon(Icons.featured_play_list), label: "Feat"),
            BottomNavigationBarItem(icon: Icon(Icons.person),label: "Profile")
          ]
          ),
      ),
    );
  }
}
