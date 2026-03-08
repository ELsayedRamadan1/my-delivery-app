// lib/features/seller/presentation/bloc/order_bloc.dart

import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/order_entity.dart';
import 'order_event.dart';
import 'order_state.dart';

class OrderBloc extends Bloc<OrderEvent, OrderState> {
  OrderBloc() : super(OrderInitial()) {
    on<LoadOrdersEvent>(_onLoadOrders);
    on<FilterOrdersEvent>(_onFilterOrders);
    on<CreateOrderEvent>(_onCreateOrder);
    on<LoadOrderDetailsEvent>(_onLoadOrderDetails);
    on<ApproveOrderEvent>(_onApproveOrder);
    on<SearchOrdersEvent>(_onSearchOrders);
  }

  // Mock data - replace with real API calls
  static final List<OrderEntity> _mockOrders = List.generate(10, (i) {
    final statuses = [OrderStatus.all, OrderStatus.delivery, OrderStatus.pending];
    final types = [DeliveryType.bike, DeliveryType.car, DeliveryType.personal];
    final categories = [OrderCategory.watch, OrderCategory.bag, OrderCategory.mobile];
    final products = ['Casio Watch 55', 'Gucci Bag Pro', 'iPhone 15 Pro', 'Samsung Galaxy S24', 'Nike Air Max'];
    return OrderEntity(
      id: 'order_$i',
      productName: products[i % products.length],
      imageUrl: '',
      fromLocation: 'October, District 2, Street 10',
      toLocation: 'Cairo, Nasr City, Street 5',
      deliveryTime: DateTime.now().add(Duration(days: i + 1)),
      price: 300.0 + (i * 50),
      commission: 50.0 + (i * 10),
      notes: 'Customer phone: 01555555526 - Delivery from 3-9 PM',
      deliveryType: types[i % types.length],
      category: categories[i % categories.length],
      status: statuses[i % statuses.length],
      sellerName: 'Ahmed Ali',
      sellerEmail: 'ahmed.ali@gmail.com',
      createdAt: DateTime.now().subtract(Duration(days: i)),
      rating: 3.5 + (i % 2) * 0.5,
      reviewCount: 10 + (i * 5),
    );
  });

  Future<void> _onLoadOrders(LoadOrdersEvent event, Emitter<OrderState> emit) async {
    emit(OrderLoading());
    await Future.delayed(const Duration(milliseconds: 600));
    final filtered = event.filter == OrderStatus.all
        ? _mockOrders
        : _mockOrders.where((o) => o.status == event.filter).toList();
    emit(OrdersLoaded(orders: filtered, currentFilter: event.filter));
  }

  Future<void> _onFilterOrders(FilterOrdersEvent event, Emitter<OrderState> emit) async {
    emit(OrderLoading());
    await Future.delayed(const Duration(milliseconds: 300));
    final filtered = event.filter == OrderStatus.all
        ? _mockOrders
        : _mockOrders.where((o) => o.status == event.filter).toList();
    emit(OrdersLoaded(orders: filtered, currentFilter: event.filter));
  }

  Future<void> _onCreateOrder(CreateOrderEvent event, Emitter<OrderState> emit) async {
    emit(OrderLoading());
    await Future.delayed(const Duration(seconds: 1));
    emit(OrderCreated());
  }

  Future<void> _onLoadOrderDetails(LoadOrderDetailsEvent event, Emitter<OrderState> emit) async {
    emit(OrderLoading());
    await Future.delayed(const Duration(milliseconds: 400));
    final order = _mockOrders.firstWhere(
      (o) => o.id == event.orderId,
      orElse: () => _mockOrders.first,
    );
    emit(OrderDetailsLoaded(order: order));
  }

  Future<void> _onApproveOrder(ApproveOrderEvent event, Emitter<OrderState> emit) async {
    emit(OrderLoading());
    await Future.delayed(const Duration(milliseconds: 500));
    emit(OrderApproved());
  }

  Future<void> _onSearchOrders(SearchOrdersEvent event, Emitter<OrderState> emit) async {
    emit(OrderLoading());
    await Future.delayed(const Duration(milliseconds: 400));
    final results = _mockOrders
        .where((o) => o.productName.toLowerCase().contains(event.query.toLowerCase()))
        .toList();
    emit(OrdersLoaded(orders: results));
  }
}
