// lib/app.dart

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/domain/entities/user_entity.dart';
import 'features/auth/presentation/bloc/auth_bloc.dart';
import 'features/auth/presentation/bloc/auth_event.dart';
import 'features/auth/presentation/bloc/auth_state.dart';
import 'features/auth/presentation/pages/splash_page.dart';
import 'features/auth/presentation/pages/select_role_page.dart';
import 'features/auth/presentation/pages/login_options_page.dart';
import 'features/auth/presentation/pages/login_email_page.dart';
import 'features/auth/presentation/pages/register_email_page.dart';
import 'features/auth/presentation/pages/forgot_password_page.dart';
import 'features/seller/presentation/bloc/order_bloc.dart';
import 'features/seller/presentation/pages/seller_main_page.dart';
import 'features/delivery/presentation/pages/delivery_main_page.dart';

class DeliveryApp extends StatelessWidget {
  const DeliveryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthBloc>(create: (_) => AuthBloc()),
        BlocProvider<OrderBloc>(create: (_) => OrderBloc()),
      ],
      child: MaterialApp(
        title: 'Delivery App',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        home: const _AppNavigator(),
      ),
    );
  }
}

class _AppNavigator extends StatefulWidget {
  const _AppNavigator();

  @override
  State<_AppNavigator> createState() => _AppNavigatorState();
}

class _AppNavigatorState extends State<_AppNavigator> {
  _Screen _currentScreen = _Screen.splash;
  UserRole? _selectedRole;
  UserEntity? _currentUser;

  void _goto(_Screen screen) => setState(() => _currentScreen = screen);

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthAuthenticated) {
          setState(() => _currentUser = state.user);
          if (_selectedRole == UserRole.seller) {
            _goto(_Screen.sellerMain);
          } else {
            _goto(_Screen.deliveryMain);
          }
        } else if (state is AuthUnauthenticated) {
          _goto(_Screen.selectRole);
        }
      },
      child: _buildScreen(),
    );
  }

  Widget _buildScreen() {
    switch (_currentScreen) {
      case _Screen.splash:
        return SplashPage(
          onFinished: () => _goto(_Screen.selectRole),
        );

      case _Screen.selectRole:
        return SelectRolePage(
          onSellerTap: () {
            _selectedRole = UserRole.seller;
            _goto(_Screen.loginOptions);
          },
          onDeliveryTap: () {
            _selectedRole = UserRole.delivery;
            _goto(_Screen.loginOptions);
          },
        );

      case _Screen.loginOptions:
        return LoginOptionsPage(
          role: _selectedRole!,
          onEmailLoginTap: () => _goto(_Screen.loginEmail),
          onRegisterTap: () => _goto(_Screen.registerEmail),
        );

      case _Screen.loginEmail:
        return LoginEmailPage(
          role: _selectedRole!,
          onRegisterTap: () => _goto(_Screen.registerEmail),
          onForgotPasswordTap: () => _goto(_Screen.forgotPassword),
          onSuccess: () {}, // handled by BlocListener
        );

      case _Screen.registerEmail:
        return RegisterEmailPage(
          role: _selectedRole!,
          onLoginTap: () => _goto(_Screen.loginEmail),
          onSuccess: () {},
        );

      case _Screen.forgotPassword:
        return ForgotPasswordPage(
          onBackToLogin: () => _goto(_Screen.loginEmail),
        );

      case _Screen.sellerMain:
        return SellerMainPage(
          user: _currentUser!,
          onLogout: () {
            context.read<AuthBloc>().add(LogoutEvent());
            setState(() {
              _currentUser = null;
              _selectedRole = null;
            });
            _goto(_Screen.selectRole);
          },
        );

      case _Screen.deliveryMain:
        return DeliveryMainPage(
          user: _currentUser!,
          onLogout: () {
            context.read<AuthBloc>().add(LogoutEvent());
            setState(() {
              _currentUser = null;
              _selectedRole = null;
            });
            _goto(_Screen.selectRole);
          },
        );
    }
  }
}

enum _Screen {
  splash,
  selectRole,
  loginOptions,
  loginEmail,
  registerEmail,
  forgotPassword,
  sellerMain,
  deliveryMain,
}
