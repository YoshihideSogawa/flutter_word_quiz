import 'dart:async';

import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:word_quiz/model/quiz_page_info.dart';
import 'package:word_quiz/model/quiz_process_type.dart';
import 'package:word_quiz/model/quiz_type.dart';
import 'package:word_quiz/model/settings_input_type.dart';
import 'package:word_quiz/provider/quiz_info_notifier.dart';
import 'package:word_quiz/repository/settings/input_type_repository.dart';
import 'package:word_quiz/ui/quiz/component/answer_button.dart';
import 'package:word_quiz/ui/quiz/component/answer_view.dart';
import 'package:word_quiz/ui/quiz/component/delete_button.dart';
import 'package:word_quiz/ui/quiz/component/enter_button.dart';
import 'package:word_quiz/ui/quiz/component/give_up_button.dart';
import 'package:word_quiz/ui/quiz/component/keyboard_switch_button.dart';
import 'package:word_quiz/ui/quiz/component/next_quiz_button.dart';
import 'package:word_quiz/ui/quiz/component/quiz_changed_view.dart';
import 'package:word_quiz/ui/quiz/component/quiz_footer_info.dart';
import 'package:word_quiz/ui/quiz/component/quiz_selection_view.dart';
import 'package:word_quiz/ui/quiz/component/quiz_type.dart';
import 'package:word_quiz/ui/quiz/component/restart_button.dart';
import 'package:word_quiz/ui/quiz/component/result_button.dart';
import 'package:word_quiz/ui/quiz/component/result_view.dart';
import 'package:word_quiz/ui/quiz/component/retire_button.dart';
import 'package:word_quiz/ui/quiz/component/statistics_view.dart';
import 'package:word_quiz/ui/quiz/component/word_keyboard.dart';
import 'package:word_quiz/ui/quiz/component/word_names.dart';

/// 問題表示の共通レイアウトです。
class WordQuizLayout extends HookConsumerWidget {
  const WordQuizLayout({super.key, required this.quizPageInfo});

  /// [QuizPageInfo]
  final ValueNotifier<QuizPageInfo> quizPageInfo;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final quizType = QuizType.of(context).quizType;
    final quizInfo = ref.watch(quizInfoNotifierProvider(quizType)).value;
    final inputType = ref.watch(inputTypeRepositoryProvider);
    final wordAnimation = useState(false);
    final controlEnabled = !wordAnimation.value;

    // 判定アニメーションが終わるまでボタンと結果表示を切り替えない。
    final displayedProcess = useRef<QuizProcessType?>(null);
    if (controlEnabled) {
      displayedProcess.value = quizInfo?.quizProcess;
    }
    final process = displayedProcess.value;
    _useQuizResult(context, quizType, process);

    return SafeArea(
      top: false,
      child: LayoutBuilder(
        builder: (context, constraints) => Stack(
          children: [
            Column(
              children: [
                const SizedBox(height: 8),
                WordNames(
                  wordAnimation: wordAnimation,
                  availableWidth: constraints.maxWidth,
                  // 縦に短い画面でもキーをスクロールして操作できる高さを残す
                  maxHeight: constraints.maxHeight / 2,
                ),
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(
                            left: 16,
                            right: 16,
                            top: 4,
                          ),
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 752),
                            child: Row(
                              children: [
                                if (inputType.value == InputTypes.switching)
                                  KeyboardSwitchButton(
                                    quizPageInfo: quizPageInfo,
                                  ),
                                const Spacer(flex: 2),
                                if (_showAnswer(process))
                                  AnswerButton(quizPageInfo: quizPageInfo),
                                if (_showRetire(process))
                                  RetireButton(enabled: controlEnabled),
                                if (_showGiveUp(process, quizType))
                                  GiveUpButton(quizPageInfo: quizPageInfo),
                                if (_showNextQuiz(process, quizType))
                                  const NextQuizButton(),
                                if (_showRestart(process, quizType))
                                  RestartButton(quizPageInfo: quizPageInfo),
                                if (_showResult(process, quizType))
                                  ResultButton(quizPageInfo: quizPageInfo),
                                const Spacer(),
                                DeleteButton(enabled: controlEnabled),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        WordKeyboard(
                          wordAnimation: wordAnimation,
                          quizPageInfo: quizPageInfo,
                          availableWidth: constraints.maxWidth,
                        ),
                        const SizedBox(height: 8),
                        EnterButton(enabled: controlEnabled),
                        const SizedBox(height: 24),
                        const QuizFooterInfo(),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            if (controlEnabled && quizPageInfo.value.showAnswer)
              Positioned.fill(child: AnswerView(quizPageInfo: quizPageInfo)),
            if (controlEnabled && quizPageInfo.value.showStatistics)
              Positioned.fill(
                child: StatisticsView(quizPageInfo: quizPageInfo),
              ),
            if (quizPageInfo.value.showQuizSelection)
              Positioned.fill(
                child: QuizSelectionView(quizPageInfo: quizPageInfo),
              ),
            if (controlEnabled && quizPageInfo.value.showResult)
              Positioned.fill(child: ResultView(quizPageInfo: quizPageInfo)),
            if (quizPageInfo.value.showQuizChanged)
              Positioned.fill(
                child: QuizChangedView(quizPageInfo: quizPageInfo),
              ),
          ],
        ),
      ),
    );
  }

  /// 保存済みの結果を読み込んだときは除き、今回の終了時だけ表示します。
  void _useQuizResult(
    BuildContext context,
    QuizTypes quizType,
    QuizProcessType? process,
  ) {
    final previous = usePrevious(process);
    useEffect(() {
      if (previous != QuizProcessType.started ||
          (process != QuizProcessType.success &&
              process != QuizProcessType.failure)) {
        return null;
      }

      void showResult() {
        quizPageInfo.value = quizPageInfo.value.copyWith(
          showAnswer: false,
          showStatistics: quizType == QuizTypes.daily,
          showResult: quizType == QuizTypes.endless,
        );
      }

      Timer? timer;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!context.mounted) {
          return;
        }
        if (process == QuizProcessType.failure) {
          quizPageInfo.value = quizPageInfo.value.copyWith(showAnswer: true);
          timer = Timer(const Duration(seconds: 2), showResult);
        } else {
          showResult();
        }
      });
      return () => timer?.cancel();
    }, [quizType, process, quizPageInfo]);
  }

  /// 失敗時は答えの表示
  bool _showAnswer(QuizProcessType? quizProcess) =>
      quizProcess == QuizProcessType.failure;

  /// 問題の進行中はリタイアを表示
  bool _showRetire(QuizProcessType? quizProcess) =>
      quizProcess == QuizProcessType.started;

  /// いっぱいやるモードで正解した場合にあきらめるを表示
  bool _showGiveUp(QuizProcessType? quizProcess, QuizTypes quizType) =>
      quizType == QuizTypes.endless && quizProcess == QuizProcessType.success;

  /// いっぱいやるモードで正解している場合は「つぎへ」を表示
  bool _showNextQuiz(QuizProcessType? quizProcess, QuizTypes quizType) =>
      quizType == QuizTypes.endless && quizProcess == QuizProcessType.success;

  /// いっぱいやるモードで、問題開始前か失敗か終了時の場合のみ「はじめる」を表示
  bool _showRestart(QuizProcessType? quizProcess, QuizTypes quizType) =>
      quizType == QuizTypes.endless &&
      (quizProcess == QuizProcessType.none ||
          quizProcess == QuizProcessType.failure ||
          quizProcess == QuizProcessType.quit);

  /// いっぱいやるモードで、失敗か終了した場合に結果を表示
  bool _showResult(QuizProcessType? quizProcess, QuizTypes quizType) =>
      quizType == QuizTypes.endless &&
      (quizProcess == QuizProcessType.failure ||
          quizProcess == QuizProcessType.quit);
}
