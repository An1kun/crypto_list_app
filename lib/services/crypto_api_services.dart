import 'package:dio/dio.dart';
import '../models/crypto_assets.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class CryptoApiService {
  static const String baseUrl = 'https://rest.coincap.io/v3';
  late final Dio _dio;
  final apiKey = dotenv.env['API_KEY'];

  CryptoApiService() {
    _dio = Dio(BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ));
  }

  Future<List<CryptoAsset>> getAssets({
    int limit = 15,
    int offset = 0,
  }) async {
    try {
      final response = await _dio.get(
        '/assets',
        queryParameters: {
          'limit': limit,
          'offset': offset,
          'apiKey': apiKey,
        },
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = response.data['data'];
        return data.map((json) => CryptoAsset.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load crypto assets');
      }
    } on DioException catch (e) {
      throw Exception('Network error: ${e.message}');
    }
  }
}
