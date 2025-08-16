import 'package:flutter/material.dart';
import '../models/product_model.dart';
import '../services/api_service.dart';

class ProductProvider extends ChangeNotifier {
  List<Product> _products = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<Product> get products => _products;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> loadProducts() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final api = ApiService();
      _products = await api.fetchProducts();
    } catch (e) {
      _errorMessage = "Failed to load products. Please try again.";
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
