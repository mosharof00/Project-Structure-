import '../config/app_config.dart';

class ApiEndpoint {
  ///  Base URL
  static const String domainUrl = AppConfig.domainUrl;
  static const String baseUrl = '$domainUrl/api';

  ///  Auth
  static const String register = '$baseUrl/register'; // post
  static const String login = '$baseUrl/login'; // post

  ///  product
  static const String productList = '$baseUrl/product/list'; // get
  static const String productDetails = '$baseUrl/product/details'; // get

  static const String categoryList = '$baseUrl/category/list'; // get

}