/// API 异常模型。统一承载网络、解析和服务端业务错误。
class ApiException implements Exception {
  const ApiException({
    required this.message,
    this.statusCode,
    this.code,
    this.cause,
  });

  /// 给 UI 或日志展示的错误说明。
  final String message;

  /// HTTP 状态码；网络未到达服务端时为空。
  final int? statusCode;

  /// 服务端业务错误码；用于后续精确映射多语言提示。
  final String? code;

  /// 原始异常对象，便于调试时追踪底层错误。
  final Object? cause;

  @override
  String toString() {
    final parts = <String>[
      if (statusCode != null) 'statusCode=$statusCode',
      if (code != null) 'code=$code',
      'message=$message',
    ];
    return 'ApiException(${parts.join(', ')})';
  }
}
