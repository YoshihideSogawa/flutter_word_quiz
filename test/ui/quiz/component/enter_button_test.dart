import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:word_quiz/logic/date_utils.dart';
import 'package:word_quiz/model/quiz_info.dart';
import 'package:word_quiz/model/quiz_process_type.dart';
import 'package:word_quiz/model/quiz_type.dart';
import 'package:word_quiz/model/word_input.dart';
import 'package:word_quiz/repository/monster_list_repository.dart';
import 'package:word_quiz/ui/quiz/component/answer_view.dart';
import 'package:word_quiz/ui/quiz/component/enter_button.dart';
import 'package:word_quiz/ui/quiz/component/result_view.dart';
import 'package:word_quiz/ui/quiz/component/statistics_view.dart';
import 'package:word_quiz/ui/quiz/daily/daily_quiz_page.dart';
import 'package:word_quiz/ui/quiz/endless/endless_quiz_page.dart';

import '../../../mock/fake_monster_list_repository.dart';
import '../../../mock/mock_box_data.dart';
import '../../../mock/monster_test_list.dart';

void main() {
  Future<OverrideAndBox> pumpQuiz(
    WidgetTester tester, {
    QuizTypes quizType = QuizTypes.daily,
    String input = '',
    int maxAnswer = 10,
  }) async {
    final data = quizOverrideAndBox(
      quizType: quizType,
      quizInfo: QuizInfo(
        quizProcess: QuizProcessType.started,
        quizType: quizType,
        answer: monsterTestList.first,
        playDate: generateDate(),
        maxAnswer: maxAnswer,
      ),
      wordInput: WordInput(wordsList: [input.split('')]),
    );
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          data.override,
          settingsOverride(),
          appPropertyOverride(parentalControl: false),
          monsterListRepositoryProvider.overrideWith(
            FakeMonsterListRepository.new,
          ),
        ],
        child: MaterialApp(
          home: quizType == QuizTypes.daily
              ? const DailyQuizPage()
              : const EndlessQuizPage(),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.byType(EnterButton));
    return data;
  }

  Future<void> submit(WidgetTester tester) async {
    await tester.tap(find.text('かくてい'));
    await tester.pump();
    await tester.pump();
  }

  testWidgets('入力なしで確定すると入力を促す', (tester) async {
    await pumpQuiz(tester);
    await submit(tester);
    await tester.pumpAndSettle();
    expect(find.text('ポケモンの なまえをいれてね'), findsOneWidget);
  });

  testWidgets('存在しない名前のメッセージはOKで閉じる', (tester) async {
    await pumpQuiz(tester, input: 'テスト');
    await submit(tester);
    await tester.pumpAndSettle();
    expect(find.text('そのポケモンはいません'), findsOneWidget);
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('snack_bar')), findsNothing);
  });

  for (final quizType in QuizTypes.values) {
    testWidgets('$quizType 正解したら判定後に成績を表示する', (tester) async {
      final data = await pumpQuiz(tester, quizType: quizType, input: 'フシギダネ');
      await submit(tester);
      expect(parseQuizInfo(data.box)?.quizProcess, QuizProcessType.success);
      expect(parseQuizStatistics(data.box)?.clearCount, 1);
      expect(find.byType(StatisticsView), findsNothing);
      expect(find.byType(ResultView), findsNothing);

      await tester.pump(const Duration(milliseconds: 1500));
      await tester.pumpAndSettle();
      expect(find.byType(AnswerView), findsNothing);
      if (quizType == QuizTypes.daily) {
        expect(find.byType(StatisticsView), findsOneWidget);
        expect(find.byType(ResultView), findsNothing);
      } else {
        expect(find.byType(ResultView), findsOneWidget);
        expect(find.byType(StatisticsView), findsNothing);
        expect(find.text('🎉 1 れんさ 🎉'), findsOneWidget);
      }
    });
  }

  testWidgets('不正解でも回答が残っていれば次の入力を受け付ける', (tester) async {
    final data = await pumpQuiz(tester, input: 'フシギソウ');
    await submit(tester);
    await tester.pump(const Duration(seconds: 4));
    await tester.pumpAndSettle();
    expect(parseQuizInfo(data.box)?.quizProcess, QuizProcessType.started);
    expect(parseWordInput(data.box)?.inputIndex, 1);
    expect(find.byType(AnswerView), findsNothing);
    expect(find.byType(StatisticsView), findsNothing);
    expect(
      tester.widget<EnterButton>(find.byType(EnterButton)).enabled,
      isTrue,
    );
  });

  testWidgets('最後の回答が不正解なら判定後に答えを2秒表示して統計に切り替える', (tester) async {
    final data = await pumpQuiz(tester, input: 'フシギソウ', maxAnswer: 1);
    await submit(tester);
    expect(parseQuizInfo(data.box)?.quizProcess, QuizProcessType.failure);
    expect(find.byType(AnswerView), findsNothing);
    expect(find.byType(StatisticsView), findsNothing);

    await tester.pump(const Duration(milliseconds: 1500));
    await tester.pump();
    expect(find.text('フシギダネ'), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 1999));
    expect(find.byType(AnswerView), findsOneWidget);
    expect(find.byType(StatisticsView), findsNothing);
    await tester.pump(const Duration(milliseconds: 1));
    expect(find.byType(AnswerView), findsNothing);
    expect(find.byType(StatisticsView), findsOneWidget);
  });
}
