// lib/features/seller/presentation/pages/seller_main_page.dart

import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../features/auth/domain/entities/user_entity.dart';
import 'seller_home_page.dart';
import 'create_order_page.dart';
import 'settings_page.dart';
import 'my_profile_page.dart';
import 'review_page.dart';
import 'search_page.dart';
import 'order_details_page.dart';

class SellerMainPage extends StatefulWidget {
  final UserEntity user;
  final VoidCallback onLogout;

  const SellerMainPage({super.key, required this.user, required this.onLogout});

  @override
  State<SellerMainPage> createState() => _SellerMainPageState();
}

class _SellerMainPageState extends State<SellerMainPage> {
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

  void _navigateToSearch() {
    setState(() => _showSearch = true);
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
          onApprove: () => setState(() => _showOrderDetails = false),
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
        onSearchTap: _navigateToSearch,
        onOrderTap: _navigateToOrderDetails,
      ),
      CreateOrderPage(
        onOrderCreated: () => setState(() => _currentIndex = 0),
      ),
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
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.add_circle_outline),
            activeIcon: Icon(Icons.add_circle),
            label: 'Create Order',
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
