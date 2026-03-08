// lib/features/auth/presentation/pages/login_options_page.dart

import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/widgets/app_header.dart';
import '../../domain/entities/user_entity.dart';

class LoginOptionsPage extends StatelessWidget {
  final UserRole role;
  final VoidCallback onEmailLoginTap;
  final VoidCallback onRegisterTap;

  const LoginOptionsPage({
    super.key,
    required this.role,
    required this.onEmailLoginTap,
    required this.onRegisterTap,
  });

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 30),
        child: Column(
          children: [
            Text(
              'Welcome ${role.name.toUpperCase()}',
              style: const TextStyle(
                color: AppColors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Choose how you want to continue',
              style: TextStyle(color: AppColors.white.withOpacity(0.7), fontSize: 14),
            ),
            const SizedBox(height: 40),

            _SocialButton(
              icon: Icons.apple,
              label: AppStrings.continueWithApple,
              onTap: () {},
            ),
            const SizedBox(height: 16),
            _SocialButton(
              icon: Icons.facebook,
              label: AppStrings.continueWithFacebook,
              onTap: () {},
            ),
            const SizedBox(height: 16),
            _SocialButton(
              icon: Icons.alternate_email,
              label: AppStrings.continueWithGmail,
              onTap: () {},
            ),
            const SizedBox(height: 16),
            _SocialButton(
              icon: Icons.email_outlined,
              label: AppStrings.continueWithEmail,
              onTap: onEmailLoginTap,
            ),
            const SizedBox(height: 30),

            // Divider
            Row(
              children: [
                Expanded(child: Divider(color: AppColors.white.withOpacity(0.3))),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Text(
                    'New here?',
                    style: TextStyle(color: AppColors.white.withOpacity(0.7)),
                  ),
                ),
                Expanded(child: Divider(color: AppColors.white.withOpacity(0.3))),
              ],
            ),
            const SizedBox(height: 20),

            GestureDetector(
              onTap: onRegisterTap,
              child: Container(
                height: 50,
                width: double.infinity,
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.white, width: 2),
                  borderRadius: BorderRadius.circular(25),
                ),
                child: const Center(
                  child: Text(
                    AppStrings.register,
                    style: TextStyle(
                      color: AppColors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SocialButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _SocialButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 54,
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.circular(25),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 26, color: AppColors.primary),
            const SizedBox(width: 12),
            Text(
              label,
              style: const TextStyle(
                color: AppColors.primary,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
