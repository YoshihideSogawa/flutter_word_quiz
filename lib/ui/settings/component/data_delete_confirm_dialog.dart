import 'package:material_ui/material_ui.dart';

/// データ削除確認ダイアログです。
Future<bool?> showDataDeleteDialog(BuildContext context, String contentText) {
  return showDialog<bool?>(
    context: context,
    builder: (context) => AlertDialog(
      content: Text(contentText),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: const Text('とじる'),
        ),
        TextButton(
          onPressed: () => Navigator.pop(context, true),
          child: const Text(
            'データをけす',
            style: TextStyle(
              color: Colors.redAccent,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    ),
  );
}
