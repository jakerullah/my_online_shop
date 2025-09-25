import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'app/bindings/home_binding.dart';
import 'app/routes/app_pages.dart';

void main() {
  runApp(
    GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'My Online Shop',
      initialRoute: Routes.splashScreen,
      defaultTransition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 500),
      initialBinding: HomeBinding(),
      getPages: AppPages.routes,
    ),
  );
}
