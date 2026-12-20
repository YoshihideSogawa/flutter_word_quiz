import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:word_quiz/model/quiz_type.dart';
import 'package:word_quiz/provider/keep_alive_during.dart';
import 'package:word_quiz/repository/hive_box_provider.dart';

part 'clear_quiz_data_repository.g.dart';

/// 問題データを削除します。
@riverpod
Future<void> clearQuizData(Ref ref, QuizTypes quizType) =>
    ref.keepAliveDuring(() async {
      final provider = hiveBoxProvider(quizType.boxName);
      final box = await ref.read(provider.future);
      await box.clear();
      if (ref.mounted) {
        ref.invalidate(provider);
      }
    });
