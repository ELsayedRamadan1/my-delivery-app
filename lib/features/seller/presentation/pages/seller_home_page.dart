// lib/features/seller/presentation/pages/seller_home_page.dart

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/widgets/order_card.dart';
import '../../domain/entities/order_entity.dart';
import '../bloc/order_bloc.dart';
import '../bloc/order_event.dart';
import '../bloc/order_state.dart';

class SellerHomePage extends StatefulWidget {
  final String userName;
  final VoidCallback onSearchTap;
  final Function(String orderId) onOrderTap;

  const SellerHomePage({
    super.key,
    required this.userName,
    required this.onSearchTap,
    required this.onOrderTap,
  });

  @override
  State<SellerHomePage> createState() => _SellerHomePageState();
}

class _SellerHomePageState extends State<SellerHomePage> {
  final List<_FilterChip> _filters = [
    _FilterChip(label: AppStrings.all, status: OrderStatus.all),
    _FilterChip(label: AppStrings.deliveryFilter, status: OrderStatus.delivery),
    _FilterChip(label: AppStrings.pending, status: OrderStatus.pending),
  ];
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    context.read<OrderBloc>().add(const LoadOrdersEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          'Hi ${widget.userName}',
          style: const TextStyle(
            color: AppColors.primary,
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
        backgroundColor: AppColors.background,
        elevation: 0,
        actions: [
          IconButton(
            onPressed: widget.onSearchTap,
            icon: const Icon(Icons.search, color: AppColors.primary, size: 26),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_outlined, color: AppColors.primary, size: 26),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Column(
        children: [
          // Filter chips
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
            child: Row(
              children: _filters.asMap().entries.map((e) {
                final isSelected = _selectedIndex == e.key;
                return Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: GestureDetector(
                    onTap: () {
                      setState(() => _selectedIndex = e.key);
                      context.read<OrderBloc>().add(
                            FilterOrdersEvent(filter: e.value.status),
                          );
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                      decoration: BoxDecoration(
                        color: isSelected ? AppColors.primary : AppColors.primary.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(20),
                        border: isSelected
                            ? null
                            : Border.all(color: AppColors.primary.withOpacity(0.3)),
                      ),
                      child: Text(
                        e.value.label,
                        style: TextStyle(
                          color: isSelected ? AppColors.white : AppColors.primary,
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),

          // Orders list
          Expanded(
            child: BlocBuilder<OrderBloc, OrderState>(
              builder: (context, state) {
                if (state is OrderLoading) {
                  return const Center(
                    child: CircularProgressIndicator(color: AppColors.primary),
                  );
                } else if (state is OrdersLoaded) {
                  if (state.orders.isEmpty) {
                    return const Center(
                      child: Text(
                        'No orders found',
                        style: TextStyle(color: AppColors.grey, fontSize: 16),
                      ),
                    );
                  }
                  return ListView.separated(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    itemCount: state.orders.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final order = state.orders[index];
                      return OrderCard(
                        productName: order.productName,
                        type: order.deliveryTypeLabel,
                        date: _formatDate(order.createdAt),
                        price: '${order.price.toInt()} L.E',
                        commission: '${order.commission.toInt()} L.E',
                        status: order.statusLabel,
                        onTap: () => widget.onOrderTap(order.id),
                      );
                    },
                  );
                } else if (state is OrderError) {
                  return Center(
                    child: Text(
                      state.message,
                      style: const TextStyle(color: AppColors.error),
                    ),
                  );
                }
                return const SizedBox();
              },
            ),
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}

class _FilterChip {
  final String label;
  final OrderStatus status;
  const _FilterChip({required this.label, required this.status});
}
