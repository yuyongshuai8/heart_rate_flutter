/// 服务端统一响应壳。Go API 若采用不同结构，只需要调整这里的解析逻辑。
class ApiResponse<T> {
  const ApiResponse({required this.data, this.code, this.message});

  /// 业务数据主体，对应服务端响应中的 data 字段。
  final T data;

  /// 服务端业务状态码，成功时通常为空或固定成功码。
  final String? code;

  /// 服务端返回的业务说明，错误时可进入日志或提示映射。
  final String? message;

  /// 解析标准响应壳，并用调用方传入的转换函数解析 data。
  factory ApiResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) parseData,
  ) {
    return ApiResponse<T>(
      data: parseData(json['data']),
      code: json['code'] as String?,
      message: json['message'] as String?,
    );
  }
}
