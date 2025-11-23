class ApiConstants {
  // Thay bằng IP/URL backend của bạn
  static const String baseUrl = "http://10.0.2.2:5000/api";

  // Auth
  static const String login = "$baseUrl/Auth/login";
  static const String register = "$baseUrl/Auth/register";

  // FoodItems
  static const String foodItems = "$baseUrl/FoodItems";

  // Orders 
  static const String orders = "$baseUrl/Orders";
}
