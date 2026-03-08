// lib/core/constants/app_routes.dart

class AppRoutes {
  AppRoutes._();

  static const String splash = '/';
  static const String selectRole = '/select-role';

  // Auth - Delivery
  static const String deliveryLoginOptions = '/delivery/login-options';
  static const String deliveryLoginEmail = '/delivery/login-email';
  static const String deliverySignupOptions = '/delivery/signup-options';
  static const String deliverySignupEmail = '/delivery/signup-email';
  static const String deliveryForgotPassword = '/delivery/forgot-password';

  // Auth - Seller
  static const String sellerLoginOptions = '/seller/login-options';
  static const String sellerLoginEmail = '/seller/login-email';
  static const String sellerSignupOptions = '/seller/signup-options';
  static const String sellerSignupEmail = '/seller/signup-email';
  static const String sellerForgotPassword = '/seller/forgot-password';

  // Delivery App
  static const String deliveryHome = '/delivery/home';
  static const String deliverySearch = '/delivery/search';
  static const String deliveryOrderDetails = '/delivery/order-details';
  static const String deliveryOrderDetailsPending = '/delivery/order-details-pending';
  static const String deliveryLocation = '/delivery/location';
  static const String deliveryOrderChoose = '/delivery/order-choose';
  static const String deliverySettings = '/delivery/settings';
  static const String deliveryMyProfile = '/delivery/my-profile';
  static const String deliveryChangeUsername = '/delivery/change-username';
  static const String deliveryChangePassword = '/delivery/change-password';
  static const String deliveryChangePhone = '/delivery/change-phone';
  static const String deliveryReview = '/delivery/review';
  static const String deliveryCameraProfile = '/delivery/camera-profile';

  // Seller App
  static const String sellerHome = '/seller/home';
  static const String sellerSearch = '/seller/search';
  static const String sellerCreateOrder = '/seller/create-order';
  static const String sellerOrderDetails = '/seller/order-details';
  static const String sellerCameraOrder = '/seller/camera-order';
  static const String sellerSettings = '/seller/settings';
  static const String sellerMyProfile = '/seller/my-profile';
  static const String sellerChangeUsername = '/seller/change-username';
  static const String sellerChangePassword = '/seller/change-password';
  static const String sellerChangePhone = '/seller/change-phone';
  static const String sellerReview = '/seller/review';
  static const String sellerCameraProfile = '/seller/camera-profile';
}
