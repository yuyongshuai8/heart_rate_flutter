/// Go API 配置。当前使用占位 baseUrl，服务端域名确定后只需要替换这里。
class ApiConfig {
  const ApiConfig({
    this.baseUrl = 'https://api.example.com',
    this.connectTimeout = const Duration(seconds: 12),
    this.receiveTimeout = const Duration(seconds: 20),
    this.sendTimeout = const Duration(seconds: 20),
  });

  /// Go API 根地址；开发、测试、生产环境后续可通过构建配置切换。
  final String baseUrl;

  /// 建立连接的最长等待时间。
  final Duration connectTimeout;

  /// 接收服务端响应的最长等待时间。
  final Duration receiveTimeout;

  /// 发送请求体的最长等待时间。
  final Duration sendTimeout;
}
