import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiUrls {
  static final String _host = dotenv.env['BASE_HOST']!;

  static final String baseURL = '$_host/api/';
  static final String register = '${baseURL}Account/register';
  static final String userProfile = '${baseURL}users/profile';
  static final String login = '${baseURL}Account/login';
  static final String googleLogin = '${baseURL}Account/google';
  static final String sendCode = '${baseURL}Account/SendCode';
  static final String verifyCode = '${baseURL}Account/RestPassword';
  static final String products = '${baseURL}Products';
  static final String categories = '${baseURL}categories';
  static final String getCarts = '${baseURL}Carts';
  static final String addToCart = '${baseURL}Carts';
  static final String orders = '${baseURL}Orders';
  static final String user = '${baseURL}admin/Users';
  static final String checkouts = '${baseURL}Checkouts';
  static final String notifications = '${baseURL}Notifications';
  static final String deviceTokens = '${baseURL}Notifications/device-token';
  static final String notificationHub = '$_host/hubs/notifications';
  static String userByUserId(String userId) => '$user/$userId';
  static final String editUser = '${baseURL}admin/edit-user';
  static String editUserByUserId(String userId) => '$editUser/$userId';
  static final String refreshToken = '${baseURL}Account/RefreshToken';
  static final String favorites = '${baseURL}Favorites';
  static String favoritesByUserId(String userId) => '$favorites/$userId';
  static String favoriteToggle(int id, String userId) =>
      '${baseURL}Favorites/$id/toggle?userId=$userId';
}