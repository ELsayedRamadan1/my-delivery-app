// lib/features/seller/presentation/bloc/order_event.dart

import 'package:equatable/equatable.dart';
import '../../domain/entities/order_entity.dart';

abstract class OrderEvent extends Equatable {
  const OrderEvent();
  @override
  List<Object?> get props => [];
}

class LoadOrdersEvent extends OrderEvent {
  final OrderStatus filter;
  const LoadOrdersEvent({this.filter = OrderStatus.all});
  @override
  List<Object?> get props => [filter];
}

class FilterOrdersEvent extends OrderEvent {
  final OrderStatus filter;
  const FilterOrdersEvent({required this.filter});
  @override
  List<Object?> get props => [filter];
}

class CreateOrderEvent extends OrderEvent {
  final String productName;
  final String fromLocation;
  final String toLocation;
  final DateTime deliveryTime;
  final double price;
  final double commission;
  final String notes;
  final DeliveryType deliveryType;
  final OrderCategory category;
  final String? imageUrl;

  const CreateOrderEvent({
    required this.productName,
    required this.fromLocation,
    required this.toLocation,
    required this.deliveryTime,
    required this.price,
    required this.commission,
    required this.notes,
    required this.deliveryType,
    required this.category,
    this.imageUrl,
  });
}

class LoadOrderDetailsEvent extends OrderEvent {
  final String orderId;
  const LoadOrderDetailsEvent({required this.orderId});
  @override
  List<Object?> get props => [orderId];
}

class ApproveOrderEvent extends OrderEvent {
  final String orderId;
  const ApproveOrderEvent({required this.orderId});
  @override
  List<Object?> get props => [orderId];
}

class SearchOrdersEvent extends OrderEvent {
  final String query;
  const SearchOrdersEvent({required this.query});
  @override
  List<Object?> get props => [query];
}
