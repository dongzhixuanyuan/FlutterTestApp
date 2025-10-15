import 'package:dio/dio.dart';

class Apiclient {
  static final Apiclient _instance = Apiclient._internal();
  factory Apiclient() => _instance;
  Apiclient._internal();

  final Dio _dio = Dio(BaseOptions(
    baseUrl: 'https://jsonplaceholder.typicode.com',
    connectTimeout: 5000,
    receiveTimeout: 3000,
    headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    },
  ))
    ..interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) {
        // 请求前的处理
        print('Request: ${options.method} ${options.path}');
        return handler.next(options);
      },
      onResponse: (response, handler) {
        // 响应后的处理
        print('Response: ${response.statusCode} ${response.data}');
        return handler.next(response);
      },
      onError: (DioError e, handler) {
        // 错误处理
        print('Error: ${e.message}');
        return handler.next(e);
      },
    ));

  Dio get instance => _dio;
}

class UserRepository {
  final Dio _dio = Apiclient().instance;

  Future<String> fetchUsers() async {
    try {
      final response = await _dio.get('');
      if (response.statusCode == 200) {
        return response.data;
      } else {
        throw Exception('Failed to load users');
      }
    } catch (e) {
      throw Exception('Failed to load users: $e');
    }
  }
}
