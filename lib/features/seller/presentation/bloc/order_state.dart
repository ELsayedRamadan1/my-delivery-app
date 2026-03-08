// lib/features/seller/presentation/bloc/order_state.dart

import 'package:equatable/equatable.dart';
import '../../domain/entities/order_entity.dart';

abstract class OrderState extends Equatable {
  const OrderState();
  @override
  List<Object?> get props => [];
}

class OrderInitial extends OrderState {}
class OrderLoading extends OrderState {}

class OrdersLoaded extends OrderState {
  final List<OrderEntity> orders;
  final OrderStatus currentFilter;
  const OrdersLoaded({required this.orders, this.currentFilter = OrderStatus.all});
  @override
  List<Object?> get props => [orders, currentFilter];
}

class OrderDetailsLoaded extends OrderState {
  final OrderEntity order;
  const OrderDetailsLoaded({required this.order});
  @override
  List<Object?> get props => [order];
}

class OrderCreated extends OrderState {}
class OrderApproved extends OrderState {}

class OrderError extends OrderState {
  final String message;
  const OrderError({required this.message});
  @override
  List<Object?> get props => [message];
}
