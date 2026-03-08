// lib/core/widgets/app_header.dart

import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class AppHeader extends StatelessWidget {
  final double size;

  const AppHeader({super.key, this.size = 120});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(size / 2),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.3),
            blurRadius: 20,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.delivery_dining,
              color: AppColors.white,
              size: size * 0.4,
            ),
            const SizedBox(height: 4),
            Text(
              'Delivery',
              style: TextStyle(
                color: AppColors.white,
                fontSize: size * 0.13,
                fontWeight: FontWeight.bold,
                letterSpacing: 1,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Full-screen auth scaffold with logo on top + rounded container at bottom
class AuthScaffold extends StatelessWidget {
  final Widget body;
  final double logoSize;

  const AuthScaffold({
    super.key,
    required this.body,
    this.logoSize = 120,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          const SizedBox(height: 80),
          AppHeader(size: logoSize),
          const SizedBox(height: 40),
          Expanded(
            child: Container(
              decoration: const BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(60),
                  topRight: Radius.circular(60),
                ),
              ),
              child: body,
            ),
          ),
        ],
      ),
    );
  }
}
