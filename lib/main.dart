import 'package:flutter/material.dart';
import 'package:super6ix_app/pages/splash_page.dart';

void main() => runApp(const Super6ixApp());

class Super6ixApp extends StatelessWidget {
  const Super6ixApp({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return MaterialApp(
      title: 'Super6ixClothingStores',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.white,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1B1464)),
      ),
      home: const SplashPage(),
    );
  }
}
