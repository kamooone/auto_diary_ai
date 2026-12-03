import 'package:auto_diary_ai/common/widgets/fit_text.dart';
import 'package:flutter/material.dart';
import '../../../share/domain/entities/shared_post.dart';
import '../../domain/services/day_grouper.dart';
import '../../domain/services/month_filter.dart';
import 'widgets/day_header.dart';
import 'widgets/month_header.dart';
import 'widgets/month_filter_bar.dart';
import 'package:auto_diary_ai/common/extensions/build_context_ext.dart';

/// AIに渡すXの投稿を選択する画面
/// 「確定」で選択した投稿の一覧を返す
class PostSelectPage extends StatefulWidget {
  const PostSelectPage({
    super.key,
    required this.posts,
    required this.initialSelection,
  });

  final List<SharedPost> posts;
  final List<SharedPost> initialSelection;

  @override
  State<PostSelectPage> createState() => _PostSelectPageState();
}

class _PostSelectPageState extends State<PostSelectPage> {
  late final _selected = {...widget.initialSelection};

  // 年と月による絞り込み
  var _filter = MonthFilter.none;

  late final _times = widget.posts.map((e) => e.receivedAt).toList();

  // 絞り込み後の投稿
  List<SharedPost> get _visible =>
      widget.posts.where((e) => _filter.matches(e.receivedAt)).toList();

  // 開いている月。初めは、すべて閉じている(件数が多くても、月の一覧から選べる)
  final _expandedMonths = <DateTime>{};

  // その月の投稿が、すべて選択されていれば解除し、そうでなければすべて選択する
  void _toggleMonth(MonthGroup<SharedPost> month) {
    setState(() {
      if (month.items.every(_selected.contains)) {
        _selected.removeAll(month.items);
      } else {
        _selected.addAll(month.items);
      }
    });
  }

  void _toggleExpanded(DateTime month) {
    setState(() {
      _expandedMonths.contains(month)
          ? _expandedMonths.remove(month)
          : _expandedMonths.add(month);
    });
  }

  // その日の投稿が、すべて選択されていれば解除し、そうでなければすべて選択する
  void _toggleDay(DayGroup<SharedPost> day) {
    setState(() {
      if (day.items.every(_selected.contains)) {
        _selected.removeAll(day.items);
      } else {
        _selected.addAll(day.items);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final visible = _visible;
    final isAllSelected = visible.every(_selected.contains);

    // 月ごとの見出し、日付ごとの見出し、投稿を、1列に並べたもの
    final rows = buildMonthRows<SharedPost>(
      groupByDay<SharedPost>(visible, (e) => e.receivedAt),
      _expandedMonths,
    );

    return Scaffold(
      appBar: AppBar(
        title: FitText(context.l10n.selPosts(_selected.length, widget.posts.length)),
        actions: [
          TextButton(
            onPressed: () {
              setState(() {
                if (isAllSelected) {
                  _selected.removeAll(visible);
                } else {
                  _selected.addAll(visible);
                }
              });
            },
            child: Text(
              _filter.isActive
                  ? (isAllSelected ? context.l10n.selDeselectShown : context.l10n.selSelectShown)
                  : (isAllSelected ? context.l10n.selDeselectAll : context.l10n.selSelectAll),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          MonthFilterBar(
            times: _times,
            value: _filter,
            onChanged: (filter) => setState(() => _filter = filter),
          ),
          Expanded(child: _list(rows)),
        ],
      ),
      bottomNavigationBar: _confirmBar(context),
    );
  }

  Widget _list(List<Object> rows) {
    return ListView.separated(
      itemCount: rows.length,
      separatorBuilder: (context, index) => const Divider(height: 1),
      itemBuilder: (context, index) {
        final row = rows[index];

        // 月の見出し
        if (row is MonthGroup<SharedPost>) {
          return MonthHeader(
            month: row.month,
            selectedCount: row.items.where(_selected.contains).length,
            totalCount: row.items.length,
            onToggle: () => _toggleMonth(row),
            isExpanded: _expandedMonths.contains(row.month),
            onTap: () => _toggleExpanded(row.month),
          );
        }

        // 日付の見出し
        if (row is DayGroup<SharedPost>) {
          return DayHeader(
            date: row.date,
            selectedCount: row.items.where(_selected.contains).length,
            totalCount: row.items.length,
            onToggle: () => _toggleDay(row),
          );
        }

        final post = row as SharedPost;

        return CheckboxListTile(
          value: _selected.contains(post),
          title: Text(
            post.text.isEmpty ? context.l10n.shareNoText : post.text,
            maxLines: 4,
            overflow: TextOverflow.ellipsis,
          ),
          subtitle: Text(_time(post.receivedAt)),
          onChanged: (checked) {
            setState(() {
              if (checked ?? false) {
                _selected.add(post);
              } else {
                _selected.remove(post);
              }
            });
          },
        );
      },
    );
  }

  Widget _confirmBar(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
        child: ElevatedButton(
          // 元の並び順のまま返す
          onPressed: () => Navigator.of(
            context,
          ).pop(widget.posts.where(_selected.contains).toList()),
          child: Text(context.l10n.selConfirmCount(_selected.length)),
        ),
      ),
    );
  }

  String _time(DateTime time) {
    final hour = time.hour.toString().padLeft(2, '0');
    final minute = time.minute.toString().padLeft(2, '0');
    return "${time.month}/${time.day} $hour:$minute";
  }
}
