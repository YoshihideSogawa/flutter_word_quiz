import 'package:clock/clock.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:word_quiz/logic/date_utils.dart';
import 'package:word_quiz/model/quiz_info.dart';
import 'package:word_quiz/model/quiz_process_type.dart';
import 'package:word_quiz/model/quiz_range.dart';
import 'package:word_quiz/model/quiz_statistics.dart';
import 'package:word_quiz/model/quiz_type.dart';
import 'package:word_quiz/model/word_input.dart';
import 'package:word_quiz/model/word_name_state.dart';
import 'package:word_quiz/provider/quiz_info_notifier.dart';
import 'package:word_quiz/repository/monster_list_repository.dart';

import '../mock/fake_monster_list_repository.dart';
import '../mock/mock_box_data.dart';
import '../mock/monster_test_list.dart';

void main() {
  ProviderContainer createContainer(QuizTypes quizType) =>
      ProviderContainer.test(
        overrides: [
          quizOverride(quizType: quizType),
          monsterListRepositoryProvider.overrideWith(
            () => FakeMonsterListRepository.withMonsterList(
              monsterTestList.take(2).toList(),
            ),
          ),
        ],
      );

  test('年明けに更新すると前日と異なり、同じ日に新規開始した問題と一致する', () async {
    const quizType = QuizTypes.daily;
    final provider = quizInfoNotifierProvider(quizType);
    final container = createContainer(quizType);
    final yesterday = await withClock(Clock.fixed(DateTime(2025, 12, 31)), () {
      container.listen(provider, (_, _) {});
      return container.read(provider.future);
    });

    await withClock(Clock.fixed(DateTime(2026)), () async {
      final notifier = container.read(provider.notifier);
      expect(await notifier.refreshDailyQuiz(), isTrue);
      final today = await container.read(provider.future);
      expect(today.playDate, 20260101);
      expect(today.answer, isNot(yesterday.answer));
      final fresh = await createContainer(quizType).read(provider.future);
      expect(today.answer, fresh.answer);
      expect(await notifier.refreshDailyQuiz(), isFalse);
    });
  });

  test('同じあいことばと範囲で再挑戦すると最初の問題が再現される', () async {
    const quizType = QuizTypes.endless;
    const range = QuizRange(maxNo: 2);
    final provider = quizInfoNotifierProvider(quizType);
    final container = createContainer(quizType)..listen(provider, (_, _) {});
    final notifier = container.read(provider.notifier);
    await notifier.startQuiz('テスト', range);
    final first = await container.read(provider.future);
    expect(first.answer, isNotNull);
    await notifier.retireQuiz();
    expect(
      (await container.read(provider.future)).quizProcess,
      QuizProcessType.failure,
    );
    await notifier.startQuiz('テスト', range);
    expect(await container.read(provider.future), first);
  });

  test('updateQuiz(正答)', () async {
    const quizType = QuizTypes.daily;
    final quizInfo = QuizInfo(
      answer: monsterTestList[24],
      maxAnswer: 10,
      quizProcess: QuizProcessType.started,
      playDate: generateDate(),
    );
    const wordInput = WordInput(
      wordsResultList: [
        [
          WordNameState.match,
          WordNameState.match,
          WordNameState.match,
          WordNameState.match,
          WordNameState.match,
        ],
      ],
      inputIndex: 1,
    );
    const statistics = QuizStatistics(
      clearCount: 1,
      currentChain: 2,
      maxChain: 2,
      playCount: 3,
    );

    final overrideData = quizOverrideAndBox(
      quizType: quizType,
      quizInfo: quizInfo,
      wordInput: wordInput,
      statistics: statistics,
    );
    final container = ProviderContainer(overrides: [overrideData.override]);

    await container.read(quizInfoNotifierProvider(quizType).future);
    final result = await container
        .read(quizInfoNotifierProvider(quizType).notifier)
        .updateQuiz();

    expect(result, isTrue);

    final updatedQuizInfo = await container.read(
      quizInfoNotifierProvider(quizType).future,
    );
    expect(updatedQuizInfo.quizProcess, QuizProcessType.success);

    final updatedStatistics = parseQuizStatistics(overrideData.box);
    expect(updatedStatistics?.clearCount, 2);
    expect(updatedStatistics?.currentChain, 3);
    expect(updatedStatistics?.maxChain, 3);
    expect(updatedStatistics?.playCount, 3);
  });

  test('updateQuiz(一致数が解答文字数より少ない場合は正答にしない(例：サンダーとサンダース))', () async {
    const quizType = QuizTypes.daily;
    final quizInfo = QuizInfo(
      answer: monsterTestList[24],
      maxAnswer: 10,
      quizProcess: QuizProcessType.started,
      playDate: generateDate(),
    );
    const wordInput = WordInput(
      wordsResultList: [
        [
          WordNameState.match,
          WordNameState.match,
          WordNameState.match,
          WordNameState.match,
        ],
      ],
      inputIndex: 1,
    );
    const statistics = QuizStatistics(
      clearCount: 1,
      currentChain: 2,
      maxChain: 2,
      playCount: 3,
    );

    final overrideData = quizOverrideAndBox(
      quizType: quizType,
      quizInfo: quizInfo,
      wordInput: wordInput,
      statistics: statistics,
    );
    final container = ProviderContainer(overrides: [overrideData.override]);

    await container.read(quizInfoNotifierProvider(quizType).future);
    final result = await container
        .read(quizInfoNotifierProvider(quizType).notifier)
        .updateQuiz();

    expect(result, isNull);

    final updatedQuizInfo = await container.read(
      quizInfoNotifierProvider(quizType).future,
    );
    expect(updatedQuizInfo.quizProcess, QuizProcessType.started);

    final updatedStatistics = parseQuizStatistics(overrideData.box);
    expect(updatedStatistics, statistics);
  });
}
