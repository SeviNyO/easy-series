import 'package:easy_shop/core/service_locator.dart';
import 'package:easy_shop/core/theme.dart';
import 'package:easy_shop/features/onboarding/onboarding_page.dart';
import 'package:flutter/material.dart';

void main() {
  setupDependencies();
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Easy Shop',
      theme: MaterialTheme(TextTheme()).light(),
      darkTheme: MaterialTheme(TextTheme()).dark(),
      home: OnBoardingPage(),
    );
  }
}
