// lib/features/auth/presentation/pages/register_email_page.dart

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_header.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../domain/entities/user_entity.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_event.dart';
import '../bloc/auth_state.dart';

class RegisterEmailPage extends StatefulWidget {
  final UserRole role;
  final VoidCallback onLoginTap;
  final VoidCallback onSuccess;

  const RegisterEmailPage({
    super.key,
    required this.role,
    required this.onLoginTap,
    required this.onSuccess,
  });

  @override
  State<RegisterEmailPage> createState() => _RegisterEmailPageState();
}

class _RegisterEmailPageState extends State<RegisterEmailPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _phoneController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _onRegister() {
    if (_formKey.currentState?.validate() ?? false) {
      context.read<AuthBloc>().add(
            RegisterWithEmailEvent(
              name: _nameController.text.trim(),
              email: _emailController.text.trim(),
              password: _passwordController.text,
              phone: _phoneController.text.trim(),
              role: widget.role,
            ),
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthAuthenticated) {
          widget.onSuccess();
        } else if (state is AuthError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: AppColors.error,
            ),
          );
        }
      },
      child: AuthScaffold(
        body: Form(
          key: _formKey,
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 30),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Create Account',
                  style: TextStyle(
                    color: AppColors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Join as ${widget.role.name}',
                  style: TextStyle(color: AppColors.white.withOpacity(0.7), fontSize: 14),
                ),
                const SizedBox(height: 30),

                AppTextField(
                  hint: 'Enter Full Name',
                  label: 'Your Name',
                  prefixIcon: Icons.person_outline,
                  controller: _nameController,
                  validator: Validators.validateRequired,
                  isWhiteStyle: true,
                ),
                const SizedBox(height: 16),
                AppTextField(
                  hint: 'Enter E-Mail',
                  label: AppStrings.email,
                  prefixIcon: Icons.alternate_email,
                  keyboardType: TextInputType.emailAddress,
                  controller: _emailController,
                  validator: Validators.validateEmail,
                  isWhiteStyle: true,
                ),
                const SizedBox(height: 16),
                AppTextField(
                  hint: 'Enter password',
                  label: AppStrings.password,
                  prefixIcon: Icons.lock_outline,
                  isPassword: true,
                  controller: _passwordController,
                  validator: Validators.validatePassword,
                  isWhiteStyle: true,
                ),
                const SizedBox(height: 16),
                AppTextField(
                  hint: 'Confirm password',
                  label: AppStrings.confirmPassword,
                  prefixIcon: Icons.lock_outline,
                  isPassword: true,
                  controller: _confirmPasswordController,
                  validator: (val) => Validators.validateConfirmPassword(val, _passwordController.text),
                  isWhiteStyle: true,
                ),
                const SizedBox(height: 16),
                AppTextField(
                  hint: 'Enter Phone Number',
                  label: AppStrings.phoneNumber,
                  prefixIcon: Icons.phone_outlined,
                  keyboardType: TextInputType.phone,
                  controller: _phoneController,
                  validator: Validators.validatePhone,
                  isWhiteStyle: true,
                ),
                const SizedBox(height: 30),

                BlocBuilder<AuthBloc, AuthState>(
                  builder: (context, state) {
                    return AppButton(
                      label: AppStrings.signup,
                      backgroundColor: AppColors.background,
                      textColor: AppColors.primary,
                      isLoading: state is AuthLoading,
                      onTap: _onRegister,
                    );
                  },
                ),
                const SizedBox(height: 20),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      AppStrings.alreadyHaveAccount,
                      style: TextStyle(color: AppColors.white.withOpacity(0.8)),
                    ),
                    const SizedBox(width: 8),
                    GestureDetector(
                      onTap: widget.onLoginTap,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: AppColors.accent,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text(
                          AppStrings.logIn,
                          style: TextStyle(
                            color: AppColors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
