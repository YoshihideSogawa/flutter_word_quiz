import 'package:cupertino_ui/cupertino_ui.dart' show CupertinoLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:word_quiz/model/quiz_type.dart';
import 'package:word_quiz/model/settings_input_type.dart';
import 'package:word_quiz/ui/quiz/quiz_page.dart';
import 'package:word_quiz/ui/word_quiz.dart';

import '../mock/mock_box_data.dart';

void main() {
  testWidgets('WordQuiz', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appPropertyOverride(parentalControl: false, alreadyLaunched: true),
          settingsOverride(inputType: InputTypes.switching),
          quizOverride(quizType: QuizTypes.daily),
          quizOverride(quizType: QuizTypes.endless),
        ],
        child: const WordQuiz(),
      ),
    );

    await tester.pumpAndSettle();

    final quizPage = find.byType(QuizPage);
    expect(quizPage, findsOneWidget);

    final context = tester.element(quizPage);
    expect(Localizations.localeOf(context), const Locale('ja', 'JP'));
    expect(MaterialLocalizations.of(context).closeButtonLabel, '閉じる');
    expect(CupertinoLocalizations.of(context).todayLabel, '今日');
  });
}
