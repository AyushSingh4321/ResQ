import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:testnew/routes/appPages.dart';
import 'package:testnew/routes/appRoutes.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'ResQ',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      debugShowCheckedModeBanner: false,
      routingCallback: (routing) {
        print('Navigation: ${routing?.current} -> ${routing?.previous}');
      },
      getPages: AppPages.routes,
      initialRoute: AppRoutes.splash,
    );
  }
}
