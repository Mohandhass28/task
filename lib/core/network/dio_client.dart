import "package:dio/dio.dart";
import "package:flutter_dotenv/flutter_dotenv.dart";

class DioClient {
  static final DioClient _instance = DioClient._internal();
  factory DioClient() => _instance;
  DioClient._internal();

  late final Dio _dio;

  Dio get dio => _dio;

  void initialize() {
    final baseUrl = dotenv.env['BASE_URL'];

    _dio = Dio(
      BaseOptions(
        baseUrl: baseUrl ?? "",
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        sendTimeout: const Duration(seconds: 30),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
        },
      ),
    );
  }

  // Helper method to set authorization header
  void setAuthorizationHeader(String token) {
    _dio.options.headers["Authorization"] = "Bearer $token";
  }

  // Helper method to clear authorization header
  void clearAuthorizationHeader() {
    _dio.options.headers.remove("Authorization");
  }

  // Helper method to set custom headers
  void setCustomHeader(String key, String value) {
    _dio.options.headers[key] = value;
  }

  // Helper method to remove custom header
  void removeCustomHeader(String key) {
    _dio.options.headers.remove(key);
  }

  // Direct Dio method access
  Future<Response> post(
    String url, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) {
    return _dio.post(
      url,
      data: data,
      queryParameters: queryParameters,
      options: options,
      cancelToken: cancelToken,
    );
  }

  Future<Response> get(
    String url, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) {
    return _dio.get(
      url,
      data: data,
      queryParameters: queryParameters,
      options: options,
      cancelToken: cancelToken,
    );
  }

  Future<Response> put(
    String url, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) {
    return _dio.put(
      url,
      data: data,
      queryParameters: queryParameters,
      options: options,
      cancelToken: cancelToken,
    );
  }

  Future<Response> delete(
    String url, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) {
    return _dio.delete(
      url,
      data: data,
      queryParameters: queryParameters,
      options: options,
      cancelToken: cancelToken,
    );
  }
}
