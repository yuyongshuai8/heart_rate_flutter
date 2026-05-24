import 'package:dio/dio.dart';

import 'api_config.dart';
import 'api_exception.dart';
import 'api_response.dart';

/// Go API 客户端。封装 Dio 的基础配置、响应壳解析和异常转换。
class ApiClient {
  ApiClient({
    required ApiConfig config,
    required List<Interceptor> interceptors,
    Dio? dio,
  }) : _dio = dio ?? Dio() {
    _dio.options = BaseOptions(
      baseUrl: config.baseUrl,
      connectTimeout: config.connectTimeout,
      receiveTimeout: config.receiveTimeout,
      sendTimeout: config.sendTimeout,
      responseType: ResponseType.json,
    );
    _dio.interceptors.addAll(interceptors);
  }

  /// 底层 HTTP 客户端。通过构造注入便于测试时替换 adapter。
  final Dio _dio;

  /// 发起 GET 请求并返回解析后的业务 data。
  Future<T> getData<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    required T Function(Object? json) parseData,
  }) async {
    return _requestData<T>(
      () => _dio.get<Object?>(path, queryParameters: queryParameters),
      parseData,
    );
  }

  /// 发起 POST 请求并返回解析后的业务 data。
  Future<T> postData<T>(
    String path, {
    Object? body,
    required T Function(Object? json) parseData,
  }) async {
    return _requestData<T>(
      () => _dio.post<Object?>(path, data: body),
      parseData,
    );
  }

  /// 发起 DELETE 请求并返回解析后的业务 data。
  Future<T> deleteData<T>(
    String path, {
    Object? body,
    required T Function(Object? json) parseData,
  }) async {
    return _requestData<T>(
      () => _dio.delete<Object?>(path, data: body),
      parseData,
    );
  }

  /// 统一执行请求、识别响应壳、转换 Dio 异常，保证 repository 不直接依赖 Dio 细节。
  Future<T> _requestData<T>(
    Future<Response<Object?>> Function() request,
    T Function(Object? json) parseData,
  ) async {
    try {
      final response = await request();
      final responseData = response.data;
      if (responseData is Map<String, dynamic> &&
          responseData.containsKey('data')) {
        return ApiResponse<T>.fromJson(responseData, parseData).data;
      }
      return parseData(responseData);
    } on DioException catch (error) {
      throw _mapDioException(error);
    } on ApiException {
      rethrow;
    } catch (error) {
      throw ApiException(message: 'Failed to parse API response', cause: error);
    }
  }

  /// 将 Dio 异常转换为 App 内部 API 异常，保留服务端错误码和 HTTP 状态码。
  ApiException _mapDioException(DioException error) {
    final responseData = error.response?.data;
    if (responseData is Map<String, dynamic>) {
      return ApiException(
        message:
            responseData['message'] as String? ??
            error.message ??
            'API request failed',
        code: responseData['code'] as String?,
        statusCode: error.response?.statusCode,
        cause: error,
      );
    }

    return ApiException(
      message: error.message ?? 'Network request failed',
      statusCode: error.response?.statusCode,
      cause: error,
    );
  }
}
