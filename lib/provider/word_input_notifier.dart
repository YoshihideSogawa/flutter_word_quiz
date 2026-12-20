import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:word_quiz/logic/keyboard_checker.dart';
import 'package:word_quiz/logic/word_checker.dart';
import 'package:word_quiz/model/quiz_process_type.dart';
import 'package:word_quiz/model/quiz_type.dart';
import 'package:word_quiz/model/word_input.dart';
import 'package:word_quiz/provider/keep_alive_during.dart';
import 'package:word_quiz/provider/quiz_info_notifier.dart';
import 'package:word_quiz/repository/monster_list_repository.dart';
import 'package:word_quiz/repository/quiz/word_input_repository.dart';

part 'word_input_notifier.g.dart';

/// 文字入力に関する処理を行います。
@riverpod
class WordInputNotifier extends _$WordInputNotifier {
  Future<void> _pending = Future<void>.value();

  @override
  Future<WordInput> build(QuizTypes quizType) async {
    final wordInput = await ref.watch(
      wordInputRepositoryProvider(quizType).future,
    );

    return wordInput ?? const WordInput(wordsList: [[]]);
  }

  /// 直前の操作の保存と再読み込みを待ち、入力順に処理します。
  Future<T> _enqueue<T>(Future<T> Function(WordInput) action) =>
      ref.keepAliveDuring(() async {
        final previous = _pending;
        final done = Completer<void>();
        _pending = done.future;
        try {
          await previous;
          return await action(await future);
        } finally {
          done.complete();
        }
      });

  /// 1文字入力します。
  Future<void> inputWord(String text) => _edit((words) {
    if (text.length != 1 || words.length >= 5) {
      return null;
    }
    return [...words, text];
  });

  /// 1文字削除します。
  Future<void> deleteWord() => _edit(
    (words) => words.isEmpty ? null : words.sublist(0, words.length - 1),
  );

  Future<void> _edit(InputWords? Function(InputWords) edit) =>
      _enqueue((wordInput) async {
        final index = wordInput.inputIndex;
        final updated = edit(wordInput.wordsList[index] ?? []);
        if (updated == null) {
          return;
        }

        final wordsList = [...wordInput.wordsList]..[index] = updated;
        await ref
            .read(wordInputRepositoryProvider(quizType).notifier)
            .saveWordInput(wordInput.copyWith(wordsList: wordsList));
      });

  /// 確定を行います。
  Future<SubmitResult> submit() => _enqueue((wordInput) async {
    final quizInfo = await ref.read(quizInfoNotifierProvider(quizType).future);

    // 回答が終了している場合
    if (quizInfo.quizProcess != QuizProcessType.started) {
      return SubmitResult.skip;
    }

    final currentInputWords = wordInput.wordsList[wordInput.inputIndex] ?? [];
    // 入力がない場合
    if (currentInputWords.isEmpty) {
      return SubmitResult.noInput;
    }

    final monsterList = await ref.read(monsterListRepositoryProvider.future);
    // 入力のチェック
    final result = checkWord(monsterList, quizInfo, currentInputWords);
    // 存在しない場合
    if (result == null) {
      return SubmitResult.unknownMonster;
    }

    // 最終状態の入力結果リスト
    final nextWordsResultList = [
      ...wordInput.wordsResultList,
      result.sublist(0, currentInputWords.length),
    ];

    // マッチ結果
    final nextState = wordInput.copyWith(
      wordsList: [...wordInput.wordsList, []],
      inputIndex: wordInput.inputIndex + 1,
      wordsResultList: nextWordsResultList,
      keyResultList: checkKeyboard(wordInput.wordsList, nextWordsResultList),
    );
    await ref
        .read(wordInputRepositoryProvider(quizType).notifier)
        .saveWordInput(nextState);
    await ref.read(quizInfoNotifierProvider(quizType).notifier).updateQuiz();

    return SubmitResult.success;
  });
}

/// 確定を行った後の結果
enum SubmitResult { success, noInput, unknownMonster, skip }
