class AppUrls {
  static const String baseUrl = "https://deliver-h4re.onrender.com";
  static const String signup = "$baseUrl/api/signup";
  static const String signIn = "$baseUrl/api/signin";
  static const String checkToken = "$baseUrl/api/checkToken";
  static const String getUserData = "$baseUrl/api/user";
  static const String getCategoryProducts = "$baseUrl/api/products";
  static const String searchProducts = "$baseUrl/api/products/search";
  static const String rateAProduct = "$baseUrl/api/rate-product";
  static const String dealOfTheDay = "$baseUrl/api/deal-of-day";
  static const String addToCart = "$baseUrl/api/add-to-cart";
  static const String removeFromCart = "$baseUrl/api/remove-from-cart";
  static const String saveUserAddress = "$baseUrl/api/save-user-address";
  static const String order = "$baseUrl/api/order";
  static const String getOrders = "$baseUrl/api/orders/me";

  static const String addProduct = "$baseUrl/admin/add-product";
  static const String getAllProducts = "$baseUrl/admin/get-product";
  static const String deleteProduct = "$baseUrl/admin/delete-product";
  static const String getAllOrders = "$baseUrl/admin/get-orders";
  static const String changeStatus = "$baseUrl/admin/change-order-status";
  static const String getEarnings = "$baseUrl/admin/analytics";
}
