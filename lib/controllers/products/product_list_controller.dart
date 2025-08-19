import 'package:e_commerce_session/core/services/api_constants.dart';
import 'package:e_commerce_session/core/services/api_services.dart';
import 'package:e_commerce_session/models/product.dart';

class ProductListController {
  final ApiService apiService = ApiService();

  Future<List<Product>> getProducts() async {
    try {
      final response = await apiService.get(ApiConstants.productsEndpoint);
      if (response?.statusCode == 200) {
        final List<dynamic> data = response?.data;
        return data.map((json) => Product.fromJson(json)).toList();
      }
      return [];
    } catch (e) {
      rethrow;
    }
  }
}
