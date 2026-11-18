
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_19_safaraz/Menus/feat_page.dart';
import 'package:pas_19_safaraz/Menus/home_page.dart';
import 'package:pas_19_safaraz/Menus/profile_page.dart';

class MainMenuController extends GetxController{
    final RxInt selectedIndex = 0.obs;

    void changePage(int index){
      selectedIndex.value = index;
    }

    List<Widget> listpages = 
    [
      HomePage(),
      FeatPage(),
      ProfilePage()
    ];

}