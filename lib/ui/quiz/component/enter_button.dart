import 'dart:math';

import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:word_quiz/model/quiz_process_type.dart';
import 'package:word_quiz/model/quiz_type.dart';
import 'package:word_quiz/provider/quiz_info_notifier.dart';
import 'package:word_quiz/provider/word_input_notifier.dart';
import 'package:word_quiz/ui/quiz/app_colors.dart';
import 'package:word_quiz/ui/quiz/component/quiz_type.dart';

/// 入力確定ボタンです。
class EnterButton extends ConsumerWidget {
  const EnterButton({super.key, required this.enabled});

  /// 有効かどうか
  final bool enabled;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final quizType = QuizType.of(context).quizType;
    final size = MediaQuery.of(context).size;
    final quizInfo = ref.watch(quizInfoNotifierProvider(quizType));
    return Material(
      child: IntrinsicWidth(
        child: Ink(
          height: max(28, size.height * 0.04),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4),
            color: unusedKeyColor,
          ),
          child: InkWell(
            key: const Key('enter_button_ink_well'),
            onTap:
                enabled &&
                    quizInfo.value?.quizProcess == QuizProcessType.started
                ? () => _onTapEnter(context, ref, quizType)
                : null,
            borderRadius: BorderRadius.circular(4),
            child: Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Text(
                  'かくてい',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                    fontSize: max(10.5, size.width * 0.02),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// Enterをタップした時の処理を行います。
  Future<void> _onTapEnter(
    BuildContext context,
    WidgetRef ref,
    QuizTypes quizType,
  ) async {
    final state = ScaffoldMessenger.of(context);
    final result = await ref
        .read(wordInputNotifierProvider(quizType).notifier)
        .submit();

    if (!context.mounted || !state.mounted) {
      return;
    }
    switch (result) {
      case SubmitResult.noInput:
        _showSnackBar(state, 'ポケモンの なまえをいれてね');
      case SubmitResult.unknownMonster:
        _showSnackBar(state, 'そのポケモンはいません');
      case SubmitResult.success:
        state.hideCurrentSnackBar();
      case SubmitResult.skip:
        return;
    }
  }

  /// SnackBarを表示します。
  void _showSnackBar(ScaffoldMessengerState state, String text) {
    state
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          key: const Key('snack_bar'),
          content: Text(text),
          action: SnackBarAction(label: 'OK', onPressed: () {}),
        ),
      );
  }
}
