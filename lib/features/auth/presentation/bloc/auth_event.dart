// lib/features/auth/presentation/bloc/auth_event.dart

import 'package:equatable/equatable.dart';
import '../../domain/entities/user_entity.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();
  @override
  List<Object?> get props => [];
}

class LoginWithEmailEvent extends AuthEvent {
  final String email;
  final String password;
  final UserRole role;

  const LoginWithEmailEvent({
    required this.email,
    required this.password,
    required this.role,
  });

  @override
  List<Object?> get props => [email, password, role];
}

class RegisterWithEmailEvent extends AuthEvent {
  final String name;
  final String email;
  final String password;
  final String phone;
  final UserRole role;

  const RegisterWithEmailEvent({
    required this.name,
    required this.email,
    required this.password,
    required this.phone,
    required this.role,
  });

  @override
  List<Object?> get props => [name, email, password, phone, role];
}

class ForgotPasswordEvent extends AuthEvent {
  final String email;
  const ForgotPasswordEvent({required this.email});
  @override
  List<Object?> get props => [email];
}

class LogoutEvent extends AuthEvent {}
class CheckAuthStatusEvent extends AuthEvent {}
