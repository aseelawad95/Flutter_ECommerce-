class ApiUrls {
  //http://kashopapiaseel.runasp.net/
  //https://kashopk-proj.runasp.net/api/
  static const baseURL = 'https://kashopapiaseel.runasp.net/api/';
  static const register = '${baseURL}Account/register';
  static const userProfile = '${baseURL}users/profile';
  static const login = '${baseURL}Account/login';
  static const products = '${baseURL}Products';
  static const categories = '${baseURL}categories';
  static const getCarts = '${baseURL}Carts';
  static const addToCart = '${baseURL}Carts';
  static const orders = '${baseURL}Orders';
  static const user = '${baseURL}admin/Users';
  static const checkouts = '${baseURL}Checkouts';
  static const String notifications = '${baseURL}Notifications';
  static const String deviceTokens = '${baseURL}Notifications/device-token';
  static const String notificationHub =
    'https://kashopapiaseel.runasp.net/hubs/notifications';
  static String userByUserId(String userId) => '$user/$userId';
  static const editUser = '${baseURL}admin/edit-user';
  static String editUserByUserId(String userId) => '$editUser/$userId';
  static const refreshToken = '${baseURL}Account/RefreshToken';
  static const favorites = '${baseURL}Favorites';
  static String favoritesByUserId(String userId) => '$favorites/$userId';
  static String favoriteToggle(int id, String userId) =>
  '${baseURL}Favorites/$id/toggle?userId=$userId';
}