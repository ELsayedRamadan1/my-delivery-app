// lib/features/seller/domain/entities/order_entity.dart

import 'package:equatable/equatable.dart';

enum OrderStatus { all, delivery, pending }
enum DeliveryType { bike, car, personal }
enum OrderCategory { watch, bag, mobile, other }

class OrderEntity extends Equatable {
  final String id;
  final String productName;
  final String imageUrl;
  final String fromLocation;
  final String toLocation;
  final DateTime deliveryTime;
  final double price;
  final double commission;
  final String notes;
  final DeliveryType deliveryType;
  final OrderCategory category;
  final OrderStatus status;
  final String sellerName;
  final String sellerEmail;
  final DateTime createdAt;
  final double rating;
  final int reviewCount;

  const OrderEntity({
    required this.id,
    required this.productName,
    required this.imageUrl,
    required this.fromLocation,
    required this.toLocation,
    required this.deliveryTime,
    required this.price,
    required this.commission,
    required this.notes,
    required this.deliveryType,
    required this.category,
    required this.status,
    required this.sellerName,
    required this.sellerEmail,
    required this.createdAt,
    this.rating = 0,
    this.reviewCount = 0,
  });

  String get deliveryTypeLabel {
    switch (deliveryType) {
      case DeliveryType.bike:
        return 'Bike';
      case DeliveryType.car:
        return 'Car';
      case DeliveryType.personal:
        return 'Personal';
    }
  }

  String get statusLabel {
    switch (status) {
      case OrderStatus.all:
        return 'All';
      case OrderStatus.delivery:
        return 'Delivery';
      case OrderStatus.pending:
        return 'Pending';
    }
  }

  @override
  List<Object?> get props => [id, productName, status];
}
