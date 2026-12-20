import 'dart:math';

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:word_quiz/model/quiz_statistics.dart';
import 'package:word_quiz/model/quiz_type.dart';
import 'package:word_quiz/provider/keep_alive_during.dart';
import 'package:word_quiz/repository/quiz/statistics_repository.dart';

part 'statistics_notifier.g.dart';

/// 統計情報の処理を行います。
@riverpod
class StatisticsNotifier extends _$StatisticsNotifier {
  @override
  Future<QuizStatistics> build(QuizTypes quizType) async {
    final quizStatistics = await ref.watch(
      statisticsRepositoryProvider(quizType).future,
    );
    return quizStatistics ?? const QuizStatistics();
  }

  /// クイズ開始の情報を設定します。
  Future<void> startQuiz() => _updateStatistics(
    (current) =>
        current.copyWith(playCount: current.playCount + 1, currentChain: 0),
  );

  /// つぎのクイズ開始の情報を設定します。
  Future<void> nextQuiz() => _updateStatistics(
    (current) => current.copyWith(playCount: current.playCount + 1),
  );

  /// クイズの成功を記録します。
  Future<void> successQuiz() => _updateStatistics((current) {
    final nextChain = current.currentChain + 1;
    return current.copyWith(
      currentChain: nextChain,
      clearCount: current.clearCount + 1,
      maxChain: max(nextChain, current.maxChain),
    );
  });

  /// クイズの終了を記録します。(失敗とおわりにするケース)
  Future<void> finishQuiz() => _updateStatistics(
    (current) =>
        current.copyWith(currentChain: 0, lastChain: current.currentChain),
  );

  Future<void> _updateStatistics(
    QuizStatistics Function(QuizStatistics) update,
  ) => ref.keepAliveDuring(() async {
    await future;
    await ref
        .read(statisticsRepositoryProvider(quizType).notifier)
        .saveStatistics(update(state.requireValue));
  });
}
