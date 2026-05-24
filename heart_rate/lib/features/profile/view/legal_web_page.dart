import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../../core/constants/app_colors.dart';
import '../../../l10n/generated/app_localizations.dart';

/// 法律文档 H5 页面。URL 后续替换为正式隐私政策和服务条款地址。
class LegalWebPage extends StatefulWidget {
  const LegalWebPage({super.key, required this.type});

  /// 法律文档类型：privacy 表示隐私政策，terms 表示服务条款。
  final String type;

  @override
  State<LegalWebPage> createState() => _LegalWebPageState();
}

class _LegalWebPageState extends State<LegalWebPage> {
  /// WebView 控制器，当前加载本地占位 HTML，后续替换为正式 H5 地址。
  late final WebViewController _controller;

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..loadHtmlString(_htmlContent());
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final title = widget.type == 'terms'
        ? localizations.termsOfService
        : localizations.privacyPolicy;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 14, 18, 10),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => context.pop(),
                    icon: const Icon(
                      Icons.chevron_left_rounded,
                      size: 32,
                      color: AppColors.primary,
                    ),
                  ),
                  Expanded(
                    child: Text(
                      title,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 21,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                  const SizedBox(width: 48),
                ],
              ),
            ),
            Expanded(child: WebViewWidget(controller: _controller)),
          ],
        ),
      ),
    );
  }

  /// 生成法律文档占位 HTML，正式内容上线前保证页面可打开。
  String _htmlContent() {
    final localizations = AppLocalizations.of(context)!;
    final title = widget.type == 'terms'
        ? localizations.termsOfService
        : localizations.privacyPolicy;
    return '''
<!doctype html>
<html>
<head><meta name="viewport" content="width=device-width, initial-scale=1"><style>
body{font-family:-apple-system,BlinkMacSystemFont,sans-serif;padding:24px;line-height:1.6;color:#102321}
h1{font-size:24px} p{color:#60726f}
</style></head>
<body>
<h1>$title</h1>
<p>${localizations.legalPlaceholder}</p>
</body>
</html>
''';
  }
}
