// lib/features/delivery/presentation/pages/delivery_main_page.dart

import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../features/auth/domain/entities/user_entity.dart';
import '../../../seller/presentation/pages/order_details_page.dart';
import '../../../seller/presentation/pages/review_page.dart';
import '../../../seller/presentation/pages/search_page.dart';
import '../../../seller/presentation/pages/settings_page.dart';
import '../../../seller/presentation/pages/my_profile_page.dart';
import '../../../seller/presentation/pages/seller_home_page.dart';
import '../../presentation/pages/delivery_location_page.dart';

class DeliveryMainPage extends StatefulWidget {
  final UserEntity user;
  final VoidCallback onLogout;

  const DeliveryMainPage({super.key, required this.user, required this.onLogout});

  @override
  State<DeliveryMainPage> createState() => _DeliveryMainPageState();
}

class _DeliveryMainPageState extends State<DeliveryMainPage> {
  int _currentIndex = 0;
  String? _selectedOrderId;
  bool _showOrderDetails = false;
  bool _showSearch = false;
  bool _showProfile = false;
  bool _showReview = false;

  void _navigateToOrderDetails(String orderId) {
    setState(() {
      _selectedOrderId = orderId;
      _showOrderDetails = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_showOrderDetails && _selectedOrderId != null) {
      return WillPopScope(
        onWillPop: () async {
          setState(() => _showOrderDetails = false);
          return false;
        },
        child: OrderDetailsPage(
          orderId: _selectedOrderId!,
          canApprove: true,
          onApprove: () => setState(() => _showOrderDetails = false),
          onCancel: () => setState(() => _showOrderDetails = false),
        ),
      );
    }

    if (_showSearch) {
      return WillPopScope(
        onWillPop: () async {
          setState(() => _showSearch = false);
          return false;
        },
        child: SearchPage(onOrderTap: (id) {
          setState(() {
            _showSearch = false;
            _selectedOrderId = id;
            _showOrderDetails = true;
          });
        }),
      );
    }

    if (_showProfile) {
      return WillPopScope(
        onWillPop: () async {
          setState(() => _showProfile = false);
          return false;
        },
        child: MyProfilePage(user: widget.user, onSaved: () => setState(() => _showProfile = false)),
      );
    }

    if (_showReview) {
      return WillPopScope(
        onWillPop: () async {
          setState(() => _showReview = false);
          return false;
        },
        child: const ReviewPage(),
      );
    }

    final pages = [
      SellerHomePage(
        userName: widget.user.name,
        onSearchTap: () => setState(() => _showSearch = true),
        onOrderTap: _navigateToOrderDetails,
      ),
      DeliveryLocationPage(onOrderTap: _navigateToOrderDetails),
      SettingsPage(
        user: widget.user,
        onMyProfileTap: () => setState(() => _showProfile = true),
        onReviewTap: () => setState(() => _showReview = true),
        onLogout: widget.onLogout,
      ),
    ];

    return Scaffold(
      body: pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (i) => setState(() => _currentIndex = i),
        backgroundColor: AppColors.primary,
        selectedItemColor: AppColors.white,
        unselectedItemColor: AppColors.white.withOpacity(0.6),
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home D',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.add_location_alt_outlined),
            activeIcon: Icon(Icons.add_location_alt),
            label: 'Location',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings_outlined),
            activeIcon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}
