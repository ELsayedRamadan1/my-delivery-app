// lib/features/seller/presentation/pages/create_order_page.dart

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../domain/entities/order_entity.dart';
import '../bloc/order_bloc.dart';
import '../bloc/order_event.dart';
import '../bloc/order_state.dart';

class CreateOrderPage extends StatefulWidget {
  final VoidCallback onOrderCreated;

  const CreateOrderPage({super.key, required this.onOrderCreated});

  @override
  State<CreateOrderPage> createState() => _CreateOrderPageState();
}

class _CreateOrderPageState extends State<CreateOrderPage> {
  final _formKey = GlobalKey<FormState>();
  final _productNameCtrl = TextEditingController();
  final _fromCtrl = TextEditingController();
  final _toCtrl = TextEditingController();
  final _deliveryTimeCtrl = TextEditingController();
  final _priceCtrl = TextEditingController();
  final _commissionCtrl = TextEditingController();
  final _noteCtrl = TextEditingController();

  DeliveryType _selectedType = DeliveryType.bike;
  OrderCategory _selectedCategory = OrderCategory.watch;
  File? _imageFile;

  @override
  void dispose() {
    _productNameCtrl.dispose();
    _fromCtrl.dispose();
    _toCtrl.dispose();
    _deliveryTimeCtrl.dispose();
    _priceCtrl.dispose();
    _commissionCtrl.dispose();
    _noteCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final file = await picker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 640,
      maxHeight: 480,
      imageQuality: 80,
    );
    if (file != null) {
      setState(() => _imageFile = File(file.path));
    }
  }

  void _saveOrder() {
    if (_formKey.currentState?.validate() ?? false) {
      context.read<OrderBloc>().add(
            CreateOrderEvent(
              productName: _productNameCtrl.text.trim(),
              fromLocation: _fromCtrl.text.trim(),
              toLocation: _toCtrl.text.trim(),
              deliveryTime: DateTime.tryParse(_deliveryTimeCtrl.text) ?? DateTime.now(),
              price: double.tryParse(_priceCtrl.text) ?? 0,
              commission: double.tryParse(_commissionCtrl.text) ?? 0,
              notes: _noteCtrl.text.trim(),
              deliveryType: _selectedType,
              category: _selectedCategory,
              imageUrl: _imageFile?.path,
            ),
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<OrderBloc, OrderState>(
      listener: (context, state) {
        if (state is OrderCreated) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Order created successfully!'),
              backgroundColor: AppColors.success,
            ),
          );
          widget.onOrderCreated();
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          backgroundColor: AppColors.background,
          elevation: 0,
          title: const Text(
            'Create Order',
            style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold),
          ),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: AppColors.primary),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        body: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              // Image picker
              GestureDetector(
                onTap: _pickImage,
                child: Center(
                  child: Container(
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(60),
                    ),
                    child: _imageFile != null
                        ? ClipRRect(
                            borderRadius: BorderRadius.circular(60),
                            child: Image.file(_imageFile!, fit: BoxFit.cover),
                          )
                        : const Icon(Icons.add_photo_alternate_outlined,
                            color: AppColors.white, size: 45),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              const Center(
                child: Text(
                  AppStrings.uploadImage,
                  style: TextStyle(color: AppColors.grey),
                ),
              ),
              const SizedBox(height: 24),

              _buildField(_productNameCtrl, AppStrings.productName, 'Enter product name', Icons.inventory_2_outlined),
              const SizedBox(height: 16),
              _buildField(_fromCtrl, AppStrings.locationFrom, 'From', Icons.location_on_outlined),
              const SizedBox(height: 16),
              _buildField(_toCtrl, AppStrings.locationTo, 'To', Icons.location_searching),
              const SizedBox(height: 16),
              _buildField(_deliveryTimeCtrl, AppStrings.deliveryTime, 'DD/MM/YYYY', Icons.calendar_today_outlined,
                  type: TextInputType.datetime),
              const SizedBox(height: 16),
              _buildField(_priceCtrl, AppStrings.price, '500 L.E', Icons.attach_money,
                  type: TextInputType.number),
              const SizedBox(height: 16),
              _buildField(_commissionCtrl, AppStrings.commission, '100 L.E', Icons.monetization_on_outlined,
                  type: TextInputType.number),
              const SizedBox(height: 16),
              _buildField(_noteCtrl, AppStrings.note, 'Add any notes...', Icons.note_outlined,
                  required: false),
              const SizedBox(height: 24),

              // Delivery Type
              const Text(
                AppStrings.typeOfDelivery,
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.primary),
              ),
              const SizedBox(height: 8),
              _buildTypeChips(),

              const SizedBox(height: 20),

              // Category
              const Text(
                AppStrings.category,
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.primary),
              ),
              const SizedBox(height: 8),
              _buildCategoryChips(),

              const SizedBox(height: 30),

              BlocBuilder<OrderBloc, OrderState>(
                builder: (context, state) {
                  return AppButton(
                    label: AppStrings.save,
                    isLoading: state is OrderLoading,
                    onTap: _saveOrder,
                  );
                },
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildField(
    TextEditingController ctrl,
    String label,
    String hint,
    IconData icon, {
    TextInputType type = TextInputType.text,
    bool required = true,
  }) {
    return AppTextField(
      hint: hint,
      label: label,
      prefixIcon: icon,
      keyboardType: type,
      controller: ctrl,
      validator: required ? Validators.validateRequired : null,
    );
  }

  Widget _buildTypeChips() {
    final types = [
      _ChipOption(label: AppStrings.bike, value: DeliveryType.bike, icon: Icons.directions_bike_outlined),
      _ChipOption(label: AppStrings.car, value: DeliveryType.car, icon: Icons.directions_car_outlined),
      _ChipOption(label: AppStrings.personal, value: DeliveryType.personal, icon: Icons.person_outline),
    ];
    return Wrap(
      spacing: 10,
      children: types.map((t) {
        final isSelected = _selectedType == t.value;
        return GestureDetector(
          onTap: () => setState(() => _selectedType = t.value),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: isSelected ? AppColors.primary : AppColors.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
              border: isSelected ? null : Border.all(color: AppColors.primary.withOpacity(0.3)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(t.icon, color: isSelected ? AppColors.white : AppColors.primary, size: 18),
                const SizedBox(width: 6),
                Text(
                  t.label,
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
    );
  }

  Widget _buildCategoryChips() {
    final cats = [
      _CatOption(label: AppStrings.watch, value: OrderCategory.watch, icon: Icons.watch_outlined),
      _CatOption(label: AppStrings.bag, value: OrderCategory.bag, icon: Icons.shopping_bag_outlined),
      _CatOption(label: AppStrings.mobile, value: OrderCategory.mobile, icon: Icons.phone_iphone),
    ];
    return Wrap(
      spacing: 10,
      children: cats.map((c) {
        final isSelected = _selectedCategory == c.value;
        return GestureDetector(
          onTap: () => setState(() => _selectedCategory = c.value),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: isSelected ? AppColors.primary : AppColors.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
              border: isSelected ? null : Border.all(color: AppColors.primary.withOpacity(0.3)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(c.icon, color: isSelected ? AppColors.white : AppColors.primary, size: 18),
                const SizedBox(width: 6),
                Text(
                  c.label,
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
    );
  }
}

class _ChipOption {
  final String label;
  final DeliveryType value;
  final IconData icon;
  const _ChipOption({required this.label, required this.value, required this.icon});
}

class _CatOption {
  final String label;
  final OrderCategory value;
  final IconData icon;
  const _CatOption({required this.label, required this.value, required this.icon});
}
