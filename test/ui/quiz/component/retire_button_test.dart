import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:word_quiz/logic/date_utils.dart';
import 'package:word_quiz/model/quiz_info.dart';
import 'package:word_quiz/model/quiz_process_type.dart';
import 'package:word_quiz/model/quiz_type.dart';
import 'package:word_quiz/ui/quiz/component/answer_view.dart';
import 'package:word_quiz/ui/quiz/component/result_view.dart';
import 'package:word_quiz/ui/quiz/component/statistics_view.dart';
import 'package:word_quiz/ui/quiz/daily/daily_quiz_page.dart';
import 'package:word_quiz/ui/quiz/endless/endless_quiz_page.dart';

import '../../../mock/mock_box_data.dart';
import '../../../mock/monster_test_list.dart';

void main() {
  Future<OverrideAndBox> confirmRetire(
    WidgetTester tester,
    QuizTypes quizType,
  ) async {
    final data = quizOverrideAndBox(
      quizType: quizType,
      quizInfo: QuizInfo(
        answer: monsterTestList.first,
        quizType: quizType,
        quizProcess: QuizProcessType.started,
        playDate: generateDate(),
      ),
    );
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          data.override,
          settingsOverride(),
          appPropertyOverride(parentalControl: false),
        ],
        child: MaterialApp(
          home: quizType == QuizTypes.daily
              ? const DailyQuizPage()
              : const EndlessQuizPage(),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.flag_outlined));
    await tester.pumpAndSettle();
    expect(find.text('あきらめますか？'), findsOneWidget);
    await tester.tap(find.text('はい'));
    await tester.pumpAndSettle();
    expect(find.byType(AnswerView), findsOneWidget);
    expect(find.byType(StatisticsView), findsNothing);
    expect(find.byType(ResultView), findsNothing);
    return data;
  }

  for (final quizType in QuizTypes.values) {
    testWidgets('$quizType リタイアすると答えのあとに成績を表示する', (tester) async {
      final data = await confirmRetire(tester, quizType);
      expect(parseQuizInfo(data.box)?.quizProcess, QuizProcessType.failure);
      await tester.pump(const Duration(seconds: 2));
      await tester.pumpAndSettle();
      expect(find.byType(AnswerView), findsNothing);
      expect(
        find.byType(quizType == QuizTypes.daily ? StatisticsView : ResultView),
        findsOneWidget,
      );
    });
  }

  testWidgets('答えの表示中にページを破棄したら結果表示の予約も解除する', (tester) async {
    await confirmRetire(tester, QuizTypes.endless);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 3));
    expect(tester.takeException(), isNull);
  });
}
