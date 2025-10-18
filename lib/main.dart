import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:qykcart_shopowner/LoginScreen/LoginScreen.dart';

void main() {
  runApp(const QykCart());
}

class QykCart extends StatelessWidget {
  const QykCart({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
   return ScreenUtilInit(
      designSize: const Size(390, 850),
      builder: (context, child) => GetMaterialApp(
        debugShowCheckedModeBanner: false,
        home:  LoginScreen(),
      ),
    );
  }
}