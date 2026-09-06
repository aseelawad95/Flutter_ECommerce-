class ApiUrls {

  static const baseURL = 'https://kashopk-proj.runasp.net/api/';
  static const register = '${baseURL}Account/register';
  static const userProfile = '${baseURL}users/profile';
  static const login = '${baseURL}Account/login';
  static const products = '${baseURL}Products';
  static const categories = '${baseURL}categories';
  static const getCarts = '${baseURL}Carts';
  static const addToCart = '${baseURL}Carts';
  static const orders = '${baseURL}Orders';
   static const user = '${baseURL}admin/Users';
  static String userByUserId(String userId) => '$user/$userId';
   static const editUser = '${baseURL}admin/edit-user';
  static String editUserByUserId(String userId) => '$editUser/$userId';
  
}