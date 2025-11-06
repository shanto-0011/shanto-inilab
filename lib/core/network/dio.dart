import 'package:dio/dio.dart';

class DioClient {
  static final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'https://api.github.com',
      connectTimeout: Duration(seconds: 5),
      receiveTimeout: Duration(seconds: 3),
      headers: {
        //'Accept': 'application/vnd.github.v3+json',
        'Accept': 'application/json',
      },
    ),
  );

  static Dio get instance => _dio;
}