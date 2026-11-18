import 'dart:nativewrappers/_internal/vm/bin/common_patch.dart';

import 'package:get/get.dart';
import 'package:pas_19_safaraz/Menus/feat_page.dart';
import 'package:pas_19_safaraz/Menus/home_page.dart';
import 'package:pas_19_safaraz/Menus/profile_page.dart';
import 'package:pas_19_safaraz/Pages/detail_makanan_page.dart';
import 'package:pas_19_safaraz/Pages/login_page.dart';
import 'package:pas_19_safaraz/Pages/main_menu_page.dart';

class Routes{

  static const String loginPage = "/login_page";
  static const String featPage = "/feat_page";
  static const String profilePage = "/profile_page";
  static const String homePage = "/home_page";
  static const String mainMenuPage = "/main_menu_page";
  static const String detailMakananPage = "/detail_makanan_page";

  static final  myRoutes = [
        GetPage(name: loginPage, page: () => LoginPage()),
        GetPage(name: featPage, page: () => FeatPage()),
        GetPage(name: profilePage, page: () => ProfilePage()),
        GetPage(name: homePage, page: () => HomePage()),
        GetPage(name: mainMenuPage, page: () => MainMenuPage()),
        GetPage(name: detailMakananPage, page: () => DetailMakananPage()),
  ];
}