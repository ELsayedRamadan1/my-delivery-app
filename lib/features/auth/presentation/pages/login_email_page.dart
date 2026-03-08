// lib/features/auth/presentation/pages/login_email_page.dart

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

class LoginEmailPage extends StatefulWidget {
  final UserRole role;
  final VoidCallback onRegisterTap;
  final VoidCallback onForgotPasswordTap;
  final VoidCallback onSuccess;

  const LoginEmailPage({
    super.key,
    required this.role,
    required this.onRegisterTap,
    required this.onForgotPasswordTap,
    required this.onSuccess,
  });

  @override
  State<LoginEmailPage> createState() => _LoginEmailPageState();
}

class _LoginEmailPageState extends State<LoginEmailPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _onLogin() {
    if (_formKey.currentState?.validate() ?? false) {
      context.read<AuthBloc>().add(
            LoginWithEmailEvent(
              email: _emailController.text.trim(),
              password: _passwordController.text,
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
                  'Welcome Back!',
                  style: TextStyle(
                    color: AppColors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Login as ${widget.role.name}',
                  style: TextStyle(color: AppColors.white.withOpacity(0.7), fontSize: 14),
                ),
                const SizedBox(height: 40),

                AppTextField(
                  hint: 'Enter E-Mail',
                  label: AppStrings.email,
                  prefixIcon: Icons.alternate_email,
                  keyboardType: TextInputType.emailAddress,
                  controller: _emailController,
                  validator: Validators.validateEmail,
                  isWhiteStyle: true,
                ),
                const SizedBox(height: 20),

                AppTextField(
                  hint: 'Enter password',
                  label: AppStrings.password,
                  prefixIcon: Icons.lock_outline,
                  isPassword: true,
                  controller: _passwordController,
                  validator: Validators.validatePassword,
                  isWhiteStyle: true,
                ),
                const SizedBox(height: 10),

                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: widget.onForgotPasswordTap,
                    child: const Text(
                      AppStrings.forgotPassword,
                      style: TextStyle(color: AppColors.background),
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                BlocBuilder<AuthBloc, AuthState>(
                  builder: (context, state) {
                    return AppButton(
                      label: AppStrings.logIn,
                      backgroundColor: AppColors.background,
                      textColor: AppColors.primary,
                      isLoading: state is AuthLoading,
                      onTap: _onLogin,
                    );
                  },
                ),
                const SizedBox(height: 20),

                AppButton(
                  label: AppStrings.signup,
                  backgroundColor: AppColors.accent,
                  textColor: AppColors.white,
                  onTap: widget.onRegisterTap,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
