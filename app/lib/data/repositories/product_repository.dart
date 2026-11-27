import 'package:dio/dio.dart';
import 'package:app/data/services/api_service.dart';
import 'package:app/domain/models/product.dart';

class ProductRepository {
  final Dio _dio = ApiService.dio;


  Future<Product> create({
    required int storeId,
    required int categoryId,
    required String name,
    String? description,
    String? photo,
    required double salePrice,
    required double costPrice,
  }) async {
    try {
      final response = await _dio.post(
        '/products',
        data: {
          'storeId': storeId,
          'categoryId': categoryId,
          'name': name,
          'description': description,
          'photo': photo,
          'salePrice': salePrice,
          'costPrice': costPrice,
          // 'isAvailable': true,
        },
      );

      return Product.fromJson(response.data);
    } on DioException catch (e) {
      final message = e.response?.data is Map
          ? e.response?.data['detail'] ??
              e.response?.data['message'] ??
              'Erro ao cadastrar produto.'
          : 'Não foi possível conectar ao servidor.';

      throw Exception(message);
    }
  }
}