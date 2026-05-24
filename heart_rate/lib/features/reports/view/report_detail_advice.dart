part of 'report_detail_page.dart';

/// 报告详情页的生活方式建议区，和主详情页拆分以控制单文件复杂度。
class _AdviceList extends StatelessWidget {
  const _AdviceList();

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    return Column(
      children: [
        _AdviceItem(
          index: 1,
          title: localizations.adviceKeepRhythm,
          body: localizations.adviceKeepRhythmDetail,
        ),
        _AdviceItem(
          index: 2,
          title: localizations.adviceObserveTrend,
          body: localizations.adviceObserveTrendDetail,
        ),
      ],
    );
  }
}

class _AdviceItem extends StatelessWidget {
  const _AdviceItem({
    required this.index,
    required this.title,
    required this.body,
  });

  /// 建议序号，用于形成清晰的阅读顺序。
  final int index;

  /// 建议标题，概括本条生活方式建议的方向。
  final String title;

  /// 建议正文，解释用户可以执行的具体行动。
  final String body;

  @override
  Widget build(BuildContext context) {
    return _DarkCard(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            radius: 15,
            child: Text('$index'),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: _cardTitle),
                const SizedBox(height: 4),
                Text(body, style: _cardBody),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
