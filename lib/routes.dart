import 'package:get/get.dart';
import 'package:pas_flutter/pages/keranjang_page.dart';
import 'package:pas_flutter/pages/login_page.dart';
import 'package:pas_flutter/pages/main_menu_page.dart';
import 'package:pas_flutter/pages/transaksi_page.dart';

class Routes {
  static const String login = '/login';
  static const String mainMenu = '/mainMenu';
  static const String transaksi = '/transaksi';
  static const String keranjang = '/keranjang';

  static final myPages = [
    GetPage(
      name: login,
      page: () => LoginPage(),
    ),
    GetPage(
      name: mainMenu,
      page: () => MainMenuPage(),
    ),
    GetPage(
      name: transaksi,
      page: () => const TransaksiPage(),
    ),
    GetPage(
      name: keranjang,
      page: () => const KeranjangPage(),
    ),
  ];
}
