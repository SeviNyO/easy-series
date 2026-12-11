import 'package:easy_shop/core/service_locator.dart';
import 'package:easy_shop/features/home/presentation/home_page.dart';
import 'package:easy_shop/features/home/presentation/home_view_model.dart';
import 'package:flutter/material.dart';

class MainPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Easy Shop')),
      body: SafeArea(
        child: HomePage(viewModel: getIt<HomeViewModel>()),
      ),
    );
  }
}
