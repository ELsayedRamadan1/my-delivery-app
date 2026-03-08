// lib/features/seller/presentation/pages/settings_page.dart

import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/widgets/app_header.dart';
import '../../../../features/auth/domain/entities/user_entity.dart';

class SettingsPage extends StatelessWidget {
  final UserEntity user;
  final VoidCallback onMyProfileTap;
  final VoidCallback onReviewTap;
  final VoidCallback onLogout;

  const SettingsPage({
    super.key,
    required this.user,
    required this.onMyProfileTap,
    required this.onReviewTap,
    required this.onLogout,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(color: AppColors.background),
        child: Column(
          children: [
            const SizedBox(height: 60),
            AppHeader(size: 100),
            const SizedBox(height: 30),
            Expanded(
              child: Container(
                decoration: const BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(60),
                    topRight: Radius.circular(60),
                  ),
                ),
                child: ListView(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
                  children: [
                    _SettingItem(
                      icon: Icons.person_outline,
                      label: AppStrings.myProfile,
                      onTap: onMyProfileTap,
                    ),
                    const SizedBox(height: 20),
                    _SettingItem(
                      icon: Icons.lock_outline,
                      label: AppStrings.privacyPolicy,
                      onTap: () {},
                    ),
                    const SizedBox(height: 20),
                    _SettingItem(
                      icon: Icons.info_outline,
                      label: AppStrings.aboutApp,
                      onTap: () => _showAboutDialog(context),
                    ),
                    const SizedBox(height: 20),
                    _SettingItem(
                      icon: Icons.star_outline,
                      label: AppStrings.review,
                      onTap: onReviewTap,
                    ),
                    const SizedBox(height: 20),
                    _SettingItem(
                      icon: Icons.logout,
                      label: AppStrings.logout,
                      onTap: onLogout,
                      isDestructive: true,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showAboutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.background,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text(
          'About Delivery App',
          style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold),
        ),
        content: const Text(
          'Delivery App Management System helps sellers to deliver products fast with good cash flow, '
          'and helps delivery men to find suitable orders and increase their income.\n\nVersion 1.0.0',
          style: TextStyle(color: AppColors.darkGrey),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close', style: TextStyle(color: AppColors.primary)),
          ),
        ],
      ),
    );
  }
}

class _SettingItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool isDestructive;

  const _SettingItem({
    required this.icon,
    required this.label,
    required this.onTap,
    this.isDestructive = false,
  });

  @override
  Widget build(BuildContext context) {
    final color = isDestructive ? AppColors.error : AppColors.white;
    return GestureDetector(
      onTap: onTap,
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(25),
            ),
            child: Icon(icon, color: isDestructive ? AppColors.error : AppColors.primary, size: 26),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              label,
              style: TextStyle(color: color, fontSize: 22, fontWeight: FontWeight.w500),
            ),
          ),
          Icon(Icons.arrow_forward_ios, color: color, size: 20),
        ],
      ),
    );
  }
}
