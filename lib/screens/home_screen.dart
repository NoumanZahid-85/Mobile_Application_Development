import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Home"),
        backgroundColor: AppColors.primary,
      ),
      body: Center(
        child: Container(
          padding: const EdgeInsets.all(20),
          color: AppColors.primary,
          child: const Text(
            "Hello Flutter",
            style: TextStyle(
              color: AppColors.onPrimary,
              fontSize: 18,
            ),
          ),
        ),
      ),
    );
  }
}