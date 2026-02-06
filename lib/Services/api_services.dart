import 'dart:convert';

import 'package:http/http.dart' as http;

import '../Pages/posts/model/ProductDetailModel.dart';
import '../Pages/posts/model/ProductModel.dart';

class ApiServices {
  static Future<ProductModel> getPosts() async {
    final response = await http.get(Uri.parse('https://dummyjson.com/posts'));
    return ProductModel.fromJson(jsonDecode(response.body));
  }

  static Future<ProductDetailModel> getProductDetails(String productId) async {
    final uri = Uri.parse('https://dummyjson.com/products/$productId');
    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final decoded = jsonDecode(response.body) as Map<String, dynamic>;

      return ProductDetailModel.fromJson(decoded);
    } else {
      throw Exception('Failed to load product details: ${response.statusCode}');
    }
  }
}
