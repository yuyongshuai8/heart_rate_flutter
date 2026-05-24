part of 'report_detail_page.dart';

/// 深度报告中的简易趋势图卡片，后续接入真实 RRI 和压力趋势数据。
class _ChartCard extends StatelessWidget {
  const _ChartCard({required this.title, required this.color});

  /// 图表标题，例如 RRI 趋势或压力负荷趋势。
  final String title;

  /// 折线颜色，用于区分不同趋势类型。
  final Color color;

  @override
  Widget build(BuildContext context) {
    return _DarkCard(
      child: SizedBox(
        height: 96,
        child: CustomPaint(
          painter: _SparklinePainter(color),
          child: Align(
            alignment: Alignment.topLeft,
            child: Text(title, style: _cardTitle),
          ),
        ),
      ),
    );
  }
}

/// 趋势图占位绘制器，真实图表接入前保持深度报告的信息层次。
class _SparklinePainter extends CustomPainter {
  _SparklinePainter(this.color);

  /// 折线绘制颜色。
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final points = [
      Offset(0, size.height * .72),
      Offset(size.width * .14, size.height * .48),
      Offset(size.width * .25, size.height * .62),
      Offset(size.width * .4, size.height * .32),
      Offset(size.width * .56, size.height * .52),
      Offset(size.width * .72, size.height * .26),
      Offset(size.width, size.height * .46),
    ];
    final path = Path()..moveTo(points.first.dx, points.first.dy);
    for (final point in points.skip(1)) {
      path.lineTo(point.dx, point.dy);
    }
    canvas.drawPath(
      path,
      Paint()
        ..color = color
        ..strokeWidth = 4
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// 深色详情页通用卡片容器，统一报告摘要、指标和建议区的边距与描边。
class _DarkCard extends StatelessWidget {
  const _DarkCard({required this.child});

  /// 卡片内部内容。
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: _darkCardDecoration(),
      child: child,
    );
  }
}

/// 报告详情页深色卡片统一装饰。
BoxDecoration _darkCardDecoration() {
  return BoxDecoration(
    color: Colors.white.withValues(alpha: 0.08),
    borderRadius: BorderRadius.circular(8),
    border: Border.all(color: Colors.white.withValues(alpha: 0.14)),
  );
}

/// 深色卡片标题文字样式。
const _cardTitle = TextStyle(
  color: Colors.white,
  fontSize: 15,
  fontWeight: FontWeight.w900,
);

/// 深色卡片正文文字样式。
const _cardBody = TextStyle(color: Colors.white70, height: 1.55);
