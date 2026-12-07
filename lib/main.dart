import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'controller/keranjang_controller.dart';
import 'routes.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: "Aplikasi Kuliner & Liga Inggris",
      debugShowCheckedModeBanner: false,
      initialRoute: Routes.login,
      initialBinding: BindingsBuilder(() {
        Get.put(KeranjangController(), permanent: true);
      }),
      getPages: Routes.myPages,
    );
  }
}
