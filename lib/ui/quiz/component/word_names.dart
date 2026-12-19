import 'dart:async';
import 'dart:math';

import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:word_quiz/model/quiz_type.dart';
import 'package:word_quiz/model/word_name_state.dart';
import 'package:word_quiz/provider/word_input_notifier.dart';
import 'package:word_quiz/ui/quiz/component/name_text.dart';
import 'package:word_quiz/ui/quiz/component/quiz_type.dart';

/// 入力した名前の一覧です。
class WordNames extends StatefulHookConsumerWidget {
  const WordNames({
    super.key,
    required this.wordAnimation,
    this.availableWidth,
    this.maxHeight = double.infinity,
  });

  /// 入力文字のアニメーション中かどうか
  final ValueNotifier<bool> wordAnimation;

  /// セーフエリアを考慮した盤面の横幅
  final double? availableWidth;

  /// キーボードの表示領域を除いた盤面の最大高さ
  final double maxHeight;

  @override
  WordNamesState createState() => WordNamesState();
}

/// 入力した名前の表示と判定結果のアニメーションを管理します。
class WordNamesState extends ConsumerState<WordNames> {
  /// 文字数
  static const _wordLength = 5;

  /// 列数
  static const rowNum = 5;

  /// 名前の列同士のスペース
  static const double _wordRowSpace = 12;

  /// 文字1文字同士のスペース
  static const double _nameRowSpace = 2;

  /// 名前の各行の下に入れる余白
  static const double _rowBottomPadding = 2;

  /// 文字1文字の最大サイズ
  static const _nameTextMaxSize = Size(72, 64);

  /// 1文字のWidgetのサイズ
  late Size _wordNameSize;

  /// 入力文字用のタイマー
  Timer? _timer;

  @override
  Widget build(BuildContext context) {
    _wordNameSize = _calcWordNameSize(
      widget.availableWidth ?? MediaQuery.sizeOf(context).width,
      widget.maxHeight,
    );
    final quizType = QuizType.of(context).quizType;
    ref.listen(wordInputNotifierProvider(quizType), (previous, next) {
      if (widget.wordAnimation.value) {
        return;
      }
      // データ取得完了後
      if ((previous?.hasValue ?? false) && next.hasValue) {
        final prevResultListLength = previous!.value!.wordsResultList.length;
        final nextResultListLength = next.value!.wordsResultList.length;
        // 1つ前の状態から、判定結果が増えていた場合
        if (prevResultListLength < nextResultListLength) {
          widget.wordAnimation.value = true;
        }
      }
    });

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _buildNameColumn(false, quizType),
        const SizedBox(width: _wordRowSpace),
        _buildNameColumn(true, quizType),
      ],
    );
  }

  /// 名前を1行構築します。
  Widget _buildNameColumn(bool hasOffset, QuizTypes quizType) {
    return Column(
      children: [
        for (var i = 0; i < rowNum; i++)
          _buildNameLine(i + (hasOffset ? rowNum : 0), quizType),
      ],
    );
  }

  /// 名前を1つ構築します。
  Widget _buildNameLine(int rowIndex, QuizTypes quizType) {
    final wordInputNotifier = ref.watch(wordInputNotifierProvider(quizType));
    final nameStatesValue = useState(<WordNameState>[]);
    final wordInput = wordInputNotifier.value;
    final inputIndex = wordInput?.inputIndex ?? 0;
    final wordsResultList = wordInput?.wordsResultList ?? [];

    // 入力最終行はアニメーション対象
    final isLastRow = rowIndex == inputIndex - 1;
    final nameStates =
        (rowIndex < wordsResultList.length
            ? wordsResultList[rowIndex]
            : <WordNameState>[]) ??
        [];

    // 入力最終行がアニメーション対象の場合
    if (isLastRow && widget.wordAnimation.value) {
      // タイマーが実行中でない場合
      if (!(_timer?.isActive ?? false)) {
        void timerCallback(Timer timer) {
          // 最後の文字まで到達していたら終了
          // 1周待ってwait時間に充てる
          if (nameStatesValue.value.length == nameStates.length) {
            timer.cancel();
            widget.wordAnimation.value = false;
            return;
          }

          // 1文字ずつ増やしていく
          nameStatesValue.value = nameStates.sublist(
            0,
            nameStatesValue.value.length + 1,
          );
        }

        // タイマーの初期化
        _timer?.cancel();
        _timer = Timer.periodic(
          const Duration(milliseconds: 300),
          timerCallback,
        );
        // 初回はノータイムでコール
        timerCallback.call(_timer!);
      }
    } else {
      nameStatesValue.value = nameStates;
    }

    final wordsList = wordInput?.wordsList ?? [[]];
    return Padding(
      padding: const EdgeInsets.only(bottom: _rowBottomPadding),
      child: Row(
        children: [
          for (var i = 0; i < _wordLength; i++)
            Padding(
              padding: i == 0
                  ? EdgeInsets.zero
                  : const EdgeInsets.only(left: _nameRowSpace),
              child: NameText(
                text:
                    rowIndex < wordsList.length &&
                        i < wordsList[rowIndex]!.length
                    ? wordsList[rowIndex]![i]
                    : '',
                nameState: i < nameStatesValue.value.length
                    ? nameStatesValue.value[i]
                    : WordNameState.none,
                width: _wordNameSize.width,
                height: _wordNameSize.height,
              ),
            ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  /// 1文字のサイズを計算します。
  static Size _calcWordNameSize(double availableWidth, double maxHeight) {
    // 左右の余白と文字間のスペースを引いて、横10文字分の幅を求める
    final preferredWidth = max<double>(
      0,
      (availableWidth - _wordRowSpace - 16 - _nameRowSpace * 8) / 10,
    );
    final aspectRatio = _nameTextMaxSize.aspectRatio;
    final width = min(_nameTextMaxSize.width, preferredWidth);
    // 高さが足りない場合は、文字枠の縦横比を維持して縮める
    final maxRowHeight = max<double>(0, maxHeight / rowNum - _rowBottomPadding);
    final height = min(width / aspectRatio, maxRowHeight);
    return Size(height * aspectRatio, height);
  }
}
