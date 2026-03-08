// lib/features/delivery/presentation/pages/delivery_location_page.dart

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/order_card.dart';
import '../../../seller/domain/entities/order_entity.dart';
import '../../../seller/presentation/bloc/order_bloc.dart';
import '../../../seller/presentation/bloc/order_event.dart';
import '../../../seller/presentation/bloc/order_state.dart';

class DeliveryLocationPage extends StatefulWidget {
  final Function(String orderId) onOrderTap;

  const DeliveryLocationPage({super.key, required this.onOrderTap});

  @override
  State<DeliveryLocationPage> createState() => _DeliveryLocationPageState();
}

class _DeliveryLocationPageState extends State<DeliveryLocationPage> {
  final _fromCtrl = TextEditingController();
  final _toCtrl = TextEditingController();
  DeliveryType _selectedType = DeliveryType.bike;
  bool _searched = false;

  @override
  void dispose() {
    _fromCtrl.dispose();
    _toCtrl.dispose();
    super.dispose();
  }

  void _search() {
    setState(() => _searched = true);
    context.read<OrderBloc>().add(const LoadOrdersEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                AppStrings.typeOfDelivery,
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.primary),
              ),
            ),
            const SizedBox(height: 10),

            // Type chips
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Wrap(
                spacing: 10,
                children: [
                  DeliveryType.bike,
                  DeliveryType.car,
                  DeliveryType.personal,
                ].map((type) {
                  final isSelected = _selectedType == type;
                  final icons = {
                    DeliveryType.bike: Icons.directions_bike_outlined,
                    DeliveryType.car: Icons.directions_car_outlined,
                    DeliveryType.personal: Icons.person_outline,
                  };
                  final labels = {
                    DeliveryType.bike: AppStrings.bike,
                    DeliveryType.car: AppStrings.car,
                    DeliveryType.personal: AppStrings.personal,
                  };
                  return GestureDetector(
                    onTap: () => setState(() => _selectedType = type),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: isSelected ? AppColors.primary : AppColors.primary.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(icons[type]!, color: isSelected ? AppColors.white : AppColors.primary, size: 18),
                          const SizedBox(width: 6),
                          Text(
                            labels[type]!,
                            style: TextStyle(
                              color: isSelected ? AppColors.white : AppColors.primary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: 20),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                AppStrings.location,
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.primary),
              ),
            ),
            const SizedBox(height: 12),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: TextField(
                controller: _fromCtrl,
                decoration: InputDecoration(
                  hintText: 'Current Location (From)',
                  prefixIcon: const Icon(Icons.my_location, color: AppColors.primary),
                  enabledBorder: OutlineInputBorder(
                    borderSide: const BorderSide(color: AppColors.primary, width: 2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: const BorderSide(color: AppColors.accent, width: 2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: TextField(
                controller: _toCtrl,
                decoration: InputDecoration(
                  hintText: 'Destination (To)',
                  prefixIcon: const Icon(Icons.location_on_outlined, color: AppColors.primary),
                  enabledBorder: OutlineInputBorder(
                    borderSide: const BorderSide(color: AppColors.primary, width: 2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: const BorderSide(color: AppColors.accent, width: 2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: AppButton(
                label: AppStrings.search,
                icon: Icons.search,
                onTap: _search,
              ),
            ),

            const SizedBox(height: 20),

            if (_searched) ...[
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  'Available Orders',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.primary),
                ),
              ),
              const SizedBox(height: 10),
              Expanded(
                child: BlocBuilder<OrderBloc, OrderState>(
                  builder: (context, state) {
                    if (state is OrderLoading) {
                      return const Center(child: CircularProgressIndicator(color: AppColors.primary));
                    } else if (state is OrdersLoaded) {
                      return ListView.separated(
                        padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 4),
                        itemCount: state.orders.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 12),
                        itemBuilder: (context, i) {
                          final o = state.orders[i];
                          return OrderCard(
                            productName: o.productName,
                            type: o.deliveryTypeLabel,
                            date: '${o.createdAt.day}/${o.createdAt.month}/${o.createdAt.year}',
                            price: '${o.price.toInt()} L.E',
                            commission: '${o.commission.toInt()} L.E',
                            onTap: () => widget.onOrderTap(o.id),
                          );
                        },
                      );
                    }
                    return const SizedBox();
                  },
                ),
              ),
            ] else
              const Expanded(child: SizedBox()),
          ],
        ),
      ),
    );
  }
}
