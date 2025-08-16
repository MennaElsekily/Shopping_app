import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product_model.dart';

class ApiConstant {
  static const String baseUrl = "https://fakestoreapi.com";
}

class ApiService {
  Future<List<Product>> fetchProducts() async {
    final url = Uri.parse('${ApiConstant.baseUrl}/products');

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        print("Success: ${response.body}");
        final List<dynamic> data = json.decode(response.body);
        return data.map((json) => Product.fromJson(json)).toList();
      } else {
        print("Error: ${response.statusCode}");
        return [];
      }
    } catch (e) {
      print("Exception: $e");
      return [];
    }
  }
}
