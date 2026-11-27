import 'package:flutter/foundation.dart';
import 'package:app/data/repositories/product_repository.dart';
import 'package:app/domain/models/product.dart';

class ProductCreateViewModel extends ChangeNotifier {
  final ProductRepository repository;

  ProductCreateViewModel(this.repository);

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _error;
  String? get error => _error;

  Future<Product?> createProduct({
    required int storeId,
    required int categoryId,
    required String name,
    String? description,
    String? photo,
    required double salePrice,
    required double costPrice,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      return await repository.create(
        storeId: storeId,
        categoryId: categoryId,
        name: name,
        description: description,
        photo: photo,
        salePrice: salePrice,
        costPrice: costPrice,
      );
    } catch (e) {
      _error = e.toString().replaceFirst('Exception: ', '');
      return null;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}