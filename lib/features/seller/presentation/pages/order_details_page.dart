// lib/features/seller/presentation/pages/order_details_page.dart

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/widgets/app_button.dart';
import '../../domain/entities/order_entity.dart';
import '../bloc/order_bloc.dart';
import '../bloc/order_state.dart';

class OrderDetailsPage extends StatelessWidget {
  final String orderId;
  final bool canApprove; // for delivery man
  final VoidCallback? onApprove;
  final VoidCallback? onCancel;

  const OrderDetailsPage({
    super.key,
    required this.orderId,
    this.canApprove = false,
    this.onApprove,
    this.onCancel,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OrderBloc, OrderState>(
      builder: (context, state) {
        if (state is OrderLoading) {
          return const Scaffold(
            backgroundColor: AppColors.background,
            body: Center(child: CircularProgressIndicator(color: AppColors.primary)),
          );
        }

        // Use details if loaded, else show from list
        OrderEntity? order;
        if (state is OrderDetailsLoaded) {
          order = state.order;
        } else if (state is OrdersLoaded) {
          try {
            order = state.orders.firstWhere((o) => o.id == orderId);
          } catch (_) {}
        }

        if (order == null) {
          return const Scaffold(
            backgroundColor: AppColors.background,
            body: Center(child: Text('Order not found')),
          );
        }

        return Scaffold(
          backgroundColor: AppColors.background,
          body: SafeArea(
            child: ListView(
              children: [
                // Back button
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back, size: 30, color: AppColors.primary),
                    ),
                  ),
                ),

                // Product Image
                Container(
                  height: 180,
                  margin: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Center(
                    child: Icon(
                      Icons.shopping_bag_outlined,
                      size: 80,
                      color: AppColors.primary,
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                // Seller Info Card
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(50).copyWith(
                        topLeft: const Radius.circular(50),
                        bottomLeft: const Radius.circular(50),
                      ),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.person, size: 40, color: AppColors.background),
                        const SizedBox(width: 12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              order.sellerName,
                              style: const TextStyle(
                                color: AppColors.background,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            const Text(
                              'Seller',
                              style: TextStyle(color: AppColors.background, fontSize: 12),
                            ),
                          ],
                        ),
                        const Spacer(),
                        const Icon(Icons.access_time, color: AppColors.background, size: 16),
                        const SizedBox(width: 4),
                        Text(
                          'Sunday 15/9/2021',
                          style: TextStyle(
                            color: AppColors.background,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                // Product Name & Price
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: Text(
                          order.productName,
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                      Text(
                        '${order.price.toInt()} L.E',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                ),

                // Stars
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: Row(
                    children: [
                      ...List.generate(5, (i) => Icon(
                        Icons.star,
                        color: i < order!.rating.round() ? AppColors.gold : AppColors.lightGrey,
                        size: 20,
                      )),
                      const SizedBox(width: 6),
                      Text(
                        '${order.rating}',
                        style: const TextStyle(fontSize: 16, color: AppColors.primary),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '(${order.reviewCount} Review)',
                        style: const TextStyle(fontSize: 14, color: AppColors.grey),
                      ),
                    ],
                  ),
                ),

                // Location
                const Padding(
                  padding: EdgeInsets.fromLTRB(16, 8, 16, 4),
                  child: Text(
                    'Location',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.primary),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Row(
                    children: [
                      const Icon(Icons.circle, color: AppColors.white, size: 14),
                      const SizedBox(width: 8),
                      Text(order.fromLocation, style: const TextStyle(fontSize: 14)),
                    ],
                  ),
                ),
                const SizedBox(height: 6),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Row(
                    children: [
                      const Icon(Icons.circle, color: AppColors.accent, size: 14),
                      const SizedBox(width: 8),
                      Text(order.toLocation, style: const TextStyle(fontSize: 14)),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // Commission & Type Card
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Container(
                    height: 80,
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                '${order.commission.toInt()}',
                                style: const TextStyle(
                                  color: AppColors.background,
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const Text(
                                'Commission',
                                style: TextStyle(color: AppColors.background, fontSize: 13),
                              ),
                            ],
                          ),
                        ),
                        const Text('|', style: TextStyle(fontSize: 50, color: AppColors.background)),
                        Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                _deliveryIcon(order.deliveryType),
                                color: AppColors.background,
                                size: 28,
                              ),
                              Text(
                                order.deliveryTypeLabel,
                                style: const TextStyle(color: AppColors.background, fontSize: 13),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                // Notes
                const Padding(
                  padding: EdgeInsets.fromLTRB(16, 0, 16, 4),
                  child: Text(
                    'Notes',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.primary),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Text(
                    order.notes,
                    style: const TextStyle(fontSize: 16, color: AppColors.darkGrey),
                  ),
                ),

                const SizedBox(height: 24),

                // Action buttons (for delivery man only)
                if (canApprove) ...[
                  const Center(
                    child: Text(
                      AppStrings.areYouSureAcceptOrder,
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      children: [
                        Expanded(
                          child: AppButton(
                            label: AppStrings.approve,
                            backgroundColor: AppColors.primary,
                            onTap: () => _showApproveDialog(context),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: AppButton(
                            label: AppStrings.cancel,
                            backgroundColor: AppColors.accent,
                            onTap: onCancel ?? () => Navigator.pop(context),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],

                const SizedBox(height: 30),
              ],
            ),
          ),
        );
      },
    );
  }

  IconData _deliveryIcon(DeliveryType type) {
    switch (type) {
      case DeliveryType.bike:
        return Icons.directions_bike_outlined;
      case DeliveryType.car:
        return Icons.directions_car_outlined;
      case DeliveryType.personal:
        return Icons.person_outline;
    }
  }

  void _showApproveDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.background,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text(
          AppStrings.thankYouForChoosingOffer,
          style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold),
        ),
        actions: [
          Row(
            children: [
              Expanded(
                child: AppButton(
                  label: AppStrings.myOrder,
                  height: 45,
                  fontSize: 14,
                  onTap: () {
                    Navigator.pop(context);
                    if (onApprove != null) onApprove!();
                  },
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: AppButton(
                  label: AppStrings.chooseAnotherOrder,
                  height: 45,
                  fontSize: 12,
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.pop(context);
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
