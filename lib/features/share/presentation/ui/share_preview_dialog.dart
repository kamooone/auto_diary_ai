import 'package:flutter/material.dart';
import 'package:auto_diary_ai/common/extensions/build_context_ext.dart';

class SharePreviewDialog extends StatefulWidget {
  final String url;
  final String text;

  const SharePreviewDialog({super.key, required this.url, required this.text});

  @override
  State<SharePreviewDialog> createState() => _SharePreviewDialogState();
}

class _SharePreviewDialogState extends State<SharePreviewDialog> {
  DateTime? _selectedDate;

  Future<void> _pickDateTime() async {
    final now = DateTime.now();

    final date = await showDatePicker(
      initialEntryMode: DatePickerEntryMode.calendarOnly,
      context: context,
      initialDate: now,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );

    if (!mounted) return;
    if (date == null) return;

    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(now),
    );

    if (time == null) return;

    setState(() {
      _selectedDate = DateTime(
        date.year,
        date.month,
        date.day,
        time.hour,
        time.minute,
      );
    });
  }

  void _onConfirm() {
    if (_selectedDate == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(context.l10n.sharePickDateTime)));
      return;
    }

    // ダイアログを閉じる + 値を返す
    Navigator.of(context).pop(_selectedDate);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      scrollable: true,
      title: Text(context.l10n.shareConfirmTitle),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(context.l10n.shareText, style: const TextStyle(fontWeight: FontWeight.bold)),
          Text(widget.text.isEmpty ? context.l10n.shareTextUnavailable : widget.text),
          const SizedBox(height: 20),

          ElevatedButton(
            onPressed: _pickDateTime,
            child: Text(
              _selectedDate == null ? context.l10n.sharePickDateTimeButton : _selectedDate.toString(),
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(context.l10n.commonCancel),
        ),
        ElevatedButton(onPressed: _onConfirm, child: const Text('OK')),
      ],
    );
  }
}
