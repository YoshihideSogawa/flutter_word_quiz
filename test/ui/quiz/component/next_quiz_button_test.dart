import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:word_quiz/model/quiz_info.dart';
import 'package:word_quiz/model/quiz_process_type.dart';
import 'package:word_quiz/model/quiz_range.dart';
import 'package:word_quiz/model/quiz_statistics.dart';
import 'package:word_quiz/model/quiz_type.dart';
import 'package:word_quiz/model/word_input.dart';
import 'package:word_quiz/repository/monster_list_repository.dart';
import 'package:word_quiz/ui/quiz/component/next_quiz_button.dart';
import 'package:word_quiz/ui/quiz/component/retire_button.dart';
import 'package:word_quiz/ui/quiz/endless/endless_quiz_page.dart';

import '../../../mock/fake_monster_list_repository.dart';
import '../../../mock/mock_box_data.dart';
import '../../../mock/monster_test_list.dart';

void main() {
  // 候補を2つに絞り、どちらが直前の答えでも別の問題になることを確認する。
  for (final previous in monsterTestList.take(2)) {
    testWidgets('「つぎへ」で連鎖を保ち、${previous.name}と異なる問題を開始する', (tester) async {
      const quizType = QuizTypes.endless;
      const statistics = QuizStatistics(currentChain: 3, playCount: 4);
      final quizInfo = QuizInfo(
        quizType: quizType,
        quizProcess: QuizProcessType.success,
        answer: previous,
        quizRange: const QuizRange(maxNo: 2),
        seedText: 'あいことば',
        maxAnswer: 10,
      );
      final data = quizOverrideAndBox(
        quizType: quizType,
        quizInfo: quizInfo,
        statistics: statistics,
        wordInput: WordInput(
          wordsList: [previous.name.split(''), []],
          inputIndex: 1,
        ),
      );
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            data.override,
            settingsOverride(),
            monsterListRepositoryProvider.overrideWith(
              FakeMonsterListRepository.new,
            ),
          ],
          child: const MaterialApp(home: EndlessQuizPage()),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.byType(NextQuizButton), findsOneWidget);
      await tester.tap(find.text('つぎへ'));
      await tester.pumpAndSettle();

      final next = parseQuizInfo(data.box)!;
      expect(next.quizProcess, QuizProcessType.started);
      expect(
        next.answer,
        previous == monsterTestList.first
            ? monsterTestList[1]
            : monsterTestList.first,
      );
      expect(next.quizRange, quizInfo.quizRange);
      expect(next.seedText, quizInfo.seedText);
      expect(parseWordInput(data.box), isNull);
      expect(parseQuizStatistics(data.box), statistics.copyWith(playCount: 5));
      expect(find.byType(NextQuizButton), findsNothing);
      expect(find.byType(RetireButton), findsOneWidget);
    });
  }
}
