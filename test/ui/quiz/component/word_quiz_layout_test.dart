import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:word_quiz/model/monster_series.dart';
import 'package:word_quiz/model/quiz_info.dart';
import 'package:word_quiz/model/quiz_page_info.dart';
import 'package:word_quiz/model/quiz_process_type.dart';
import 'package:word_quiz/model/quiz_type.dart';
import 'package:word_quiz/model/settings_input_type.dart';
import 'package:word_quiz/model/word_input.dart';
import 'package:word_quiz/model/word_name_state.dart';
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
import 'package:word_quiz/ui/quiz/component/word_quiz_layout.dart';

import '../../../mock/mock_box_data.dart';

void main() {
  testWidgets('切り替えモード/Daily/started', (tester) async {
    // 端末の切り欠きやシステムバーで画面の左右と下が使えない状態
    const padding = FakeViewPadding(left: 24, right: 28, bottom: 36);
    tester.view
      ..devicePixelRatio = 1
      ..physicalSize = const Size(420, 600)
      ..padding = padding;
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetPadding);
    const quizType = QuizTypes.daily;
    final quizPageInfo = ValueNotifier(
      const QuizPageInfo(normalKeyboard: false),
    );
    const quizInfo = QuizInfo(
      quizType: quizType,
      quizProcess: QuizProcessType.started,
    );

    const wordInput = WordInput(
      wordsList: [
        ['フ', 'シ', 'ギ', 'ダ', 'ネ'],
      ],
      wordsResultList: [
        [
          WordNameState.notMatch,
          WordNameState.notMatch,
          WordNameState.hit,
          WordNameState.match,
        ],
      ],
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          quizOverride(
            quizType: quizType,
            wordInput: wordInput,
            quizInfo: quizInfo,
          ),
          settingsOverride(inputType: InputTypes.switching),
        ],
        child: MaterialApp(
          home: QuizType(
            quizType: quizType,
            child: Scaffold(body: WordQuizLayout(quizPageInfo: quizPageInfo)),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(KeyboardSwitchButton), findsOneWidget);
    expect(find.byType(AnswerButton), findsNothing);
    expect(find.byType(RetireButton), findsOneWidget);
    expect(find.byType(GiveUpButton), findsNothing);
    expect(find.byType(NextQuizButton), findsNothing);
    expect(find.byType(RestartButton), findsNothing);
    expect(find.byType(ResultButton), findsNothing);
    expect(find.byType(DeleteButton), findsOneWidget);
    expect(find.byType(WordKeyboard), findsOneWidget);
    expect(find.byType(EnterButton), findsOneWidget);
    expect(find.byType(QuizFooterInfo), findsOneWidget);

    final scrollView = find.descendant(
      of: find.byType(WordQuizLayout),
      matching: find.byType(SingleChildScrollView),
    );
    final viewport = tester.getRect(scrollView);
    final screen = tester.getRect(find.byType(Scaffold));
    expect(viewport.left, screen.left + padding.left);
    expect(viewport.right, screen.right - padding.right);
    expect(viewport.bottom, screen.bottom - padding.bottom);

    // 横長の分割ウィンドウでも確定ボタンまでスクロールできることを確認
    tester.view.physicalSize = const Size(1000, 320);
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    await tester.ensureVisible(find.byType(EnterButton));
    expect(find.byType(EnterButton).hitTestable(), findsOneWidget);
  });

  testWidgets('全表示/Daily/started', (tester) async {
    const quizType = QuizTypes.daily;
    final quizPageInfo = ValueNotifier(
      const QuizPageInfo(normalKeyboard: false),
    );
    const quizInfo = QuizInfo(
      quizType: quizType,
      quizProcess: QuizProcessType.started,
    );
    const wordInput = WordInput(
      wordsList: [
        ['フ', 'シ', 'ギ', 'ダ', 'ネ'],
      ],
      wordsResultList: [
        [
          WordNameState.notMatch,
          WordNameState.notMatch,
          WordNameState.hit,
          WordNameState.match,
        ],
      ],
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          quizOverride(
            quizType: quizType,
            wordInput: wordInput,
            quizInfo: quizInfo,
          ),
          settingsOverride(inputType: InputTypes.all),
        ],
        child: MaterialApp(
          home: QuizType(
            quizType: quizType,
            child: Scaffold(body: WordQuizLayout(quizPageInfo: quizPageInfo)),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(KeyboardSwitchButton), findsNothing);
    expect(find.byType(AnswerButton), findsNothing);
    expect(find.byType(RetireButton), findsOneWidget);
    expect(find.byType(GiveUpButton), findsNothing);
    expect(find.byType(NextQuizButton), findsNothing);
    expect(find.byType(RestartButton), findsNothing);
    expect(find.byType(ResultButton), findsNothing);
    expect(find.byType(DeleteButton), findsOneWidget);
    expect(find.byType(WordKeyboard), findsOneWidget);
    expect(find.byType(EnterButton), findsOneWidget);
    expect(find.byType(QuizFooterInfo), findsOneWidget);
  });

  testWidgets('切り替えモード/Daily/success', (tester) async {
    const quizType = QuizTypes.daily;
    const quizInfo = QuizInfo(
      quizType: quizType,
      quizProcess: QuizProcessType.success,
    );
    final quizPageInfo = ValueNotifier(
      const QuizPageInfo(normalKeyboard: false),
    );
    const wordInput = WordInput(
      wordsList: [
        ['フ', 'シ', 'ギ', 'ダ', 'ネ'],
      ],
      wordsResultList: [
        [
          WordNameState.notMatch,
          WordNameState.notMatch,
          WordNameState.hit,
          WordNameState.match,
        ],
      ],
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          quizOverride(
            quizType: quizType,
            wordInput: wordInput,
            quizInfo: quizInfo,
          ),
          settingsOverride(inputType: InputTypes.switching),
        ],
        child: MaterialApp(
          home: QuizType(
            quizType: quizType,
            child: Scaffold(body: WordQuizLayout(quizPageInfo: quizPageInfo)),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(KeyboardSwitchButton), findsOneWidget);
    expect(find.byType(AnswerButton), findsNothing);
    expect(find.byType(RetireButton), findsNothing);
    expect(find.byType(GiveUpButton), findsNothing);
    expect(find.byType(NextQuizButton), findsNothing);
    expect(find.byType(RestartButton), findsNothing);
    expect(find.byType(ResultButton), findsNothing);
    expect(find.byType(DeleteButton), findsOneWidget);
    expect(find.byType(WordKeyboard), findsOneWidget);
    expect(find.byType(EnterButton), findsOneWidget);
    expect(find.byType(QuizFooterInfo), findsOneWidget);
  });

  testWidgets('切り替えモード/Daily/failure', (tester) async {
    const quizType = QuizTypes.daily;
    final quizPageInfo = ValueNotifier(
      const QuizPageInfo(normalKeyboard: false),
    );
    const quizInfo = QuizInfo(
      quizType: quizType,
      quizProcess: QuizProcessType.failure,
    );
    const wordInput = WordInput(
      wordsList: [
        ['フ', 'シ', 'ギ', 'ダ', 'ネ'],
      ],
      wordsResultList: [
        [
          WordNameState.notMatch,
          WordNameState.notMatch,
          WordNameState.hit,
          WordNameState.match,
        ],
      ],
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          quizOverride(
            quizType: quizType,
            wordInput: wordInput,
            quizInfo: quizInfo,
          ),
          settingsOverride(inputType: InputTypes.switching),
        ],
        child: MaterialApp(
          home: QuizType(
            quizType: quizType,
            child: Scaffold(body: WordQuizLayout(quizPageInfo: quizPageInfo)),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(KeyboardSwitchButton), findsOneWidget);
    expect(find.byType(AnswerButton), findsOneWidget);
    expect(find.byType(RetireButton), findsNothing);
    expect(find.byType(GiveUpButton), findsNothing);
    expect(find.byType(NextQuizButton), findsNothing);
    expect(find.byType(RestartButton), findsNothing);
    expect(find.byType(ResultButton), findsNothing);
    expect(find.byType(DeleteButton), findsOneWidget);
    expect(find.byType(WordKeyboard), findsOneWidget);
    expect(find.byType(EnterButton), findsOneWidget);
    expect(find.byType(QuizFooterInfo), findsOneWidget);
  });

  testWidgets('切り替えモード/endless/none', (tester) async {
    const quizType = QuizTypes.endless;
    final quizPageInfo = ValueNotifier(
      const QuizPageInfo(normalKeyboard: false),
    );
    const quizInfo = QuizInfo(quizType: quizType);
    const wordInput = WordInput(
      wordsList: [
        ['フ', 'シ', 'ギ', 'ダ', 'ネ'],
      ],
      wordsResultList: [
        [
          WordNameState.notMatch,
          WordNameState.notMatch,
          WordNameState.hit,
          WordNameState.match,
        ],
      ],
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          quizOverride(
            quizType: quizType,
            wordInput: wordInput,
            quizInfo: quizInfo,
          ),
          settingsOverride(inputType: InputTypes.switching),
        ],
        child: MaterialApp(
          home: QuizType(
            quizType: quizType,
            child: Scaffold(body: WordQuizLayout(quizPageInfo: quizPageInfo)),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(KeyboardSwitchButton), findsOneWidget);
    expect(find.byType(AnswerButton), findsNothing);
    expect(find.byType(RetireButton), findsNothing);
    expect(find.byType(GiveUpButton), findsNothing);
    expect(find.byType(NextQuizButton), findsNothing);
    expect(find.byType(RestartButton), findsOneWidget);
    expect(find.byType(ResultButton), findsNothing);
    expect(find.byType(DeleteButton), findsOneWidget);
    expect(find.byType(WordKeyboard), findsOneWidget);
    expect(find.byType(EnterButton), findsOneWidget);
    expect(find.byType(QuizFooterInfo), findsOneWidget);
  });

  testWidgets('切り替えモード/endless/started', (tester) async {
    const quizType = QuizTypes.endless;
    final quizPageInfo = ValueNotifier(
      const QuizPageInfo(normalKeyboard: false),
    );
    const quizInfo = QuizInfo(
      quizType: quizType,
      quizProcess: QuizProcessType.started,
    );
    const wordInput = WordInput(
      wordsList: [
        ['フ', 'シ', 'ギ', 'ダ', 'ネ'],
      ],
      wordsResultList: [
        [
          WordNameState.notMatch,
          WordNameState.notMatch,
          WordNameState.hit,
          WordNameState.match,
        ],
      ],
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          quizOverride(
            quizType: quizType,
            wordInput: wordInput,
            quizInfo: quizInfo,
          ),
          settingsOverride(inputType: InputTypes.switching),
        ],
        child: MaterialApp(
          home: QuizType(
            quizType: quizType,
            child: Scaffold(body: WordQuizLayout(quizPageInfo: quizPageInfo)),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(KeyboardSwitchButton), findsOneWidget);
    expect(find.byType(AnswerButton), findsNothing);
    expect(find.byType(RetireButton), findsOneWidget);
    expect(find.byType(GiveUpButton), findsNothing);
    expect(find.byType(NextQuizButton), findsNothing);
    expect(find.byType(RestartButton), findsNothing);
    expect(find.byType(ResultButton), findsNothing);
    expect(find.byType(DeleteButton), findsOneWidget);
    expect(find.byType(WordKeyboard), findsOneWidget);
    expect(find.byType(EnterButton), findsOneWidget);
    expect(find.byType(QuizFooterInfo), findsOneWidget);
  });

  testWidgets('切り替えモード/endless/success', (tester) async {
    const quizType = QuizTypes.endless;
    final quizPageInfo = ValueNotifier(
      const QuizPageInfo(normalKeyboard: false),
    );
    const quizInfo = QuizInfo(
      quizType: quizType,
      quizProcess: QuizProcessType.success,
    );
    const wordInput = WordInput(
      wordsList: [
        ['フ', 'シ', 'ギ', 'ダ', 'ネ'],
      ],
      wordsResultList: [
        [
          WordNameState.notMatch,
          WordNameState.notMatch,
          WordNameState.hit,
          WordNameState.match,
        ],
      ],
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          quizOverride(
            quizType: quizType,
            wordInput: wordInput,
            quizInfo: quizInfo,
          ),
          settingsOverride(inputType: InputTypes.switching),
        ],
        child: MaterialApp(
          home: QuizType(
            quizType: quizType,
            child: Scaffold(body: WordQuizLayout(quizPageInfo: quizPageInfo)),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(KeyboardSwitchButton), findsOneWidget);
    expect(find.byType(AnswerButton), findsNothing);
    expect(find.byType(RetireButton), findsNothing);
    expect(find.byType(GiveUpButton), findsOneWidget);
    expect(find.byType(NextQuizButton), findsOneWidget);
    expect(find.byType(RestartButton), findsNothing);
    expect(find.byType(ResultButton), findsNothing);
    expect(find.byType(DeleteButton), findsOneWidget);
    expect(find.byType(WordKeyboard), findsOneWidget);
    expect(find.byType(EnterButton), findsOneWidget);
    expect(find.byType(QuizFooterInfo), findsOneWidget);
  });

  testWidgets('切り替えモード/endless/failure', (tester) async {
    const quizType = QuizTypes.endless;
    final quizPageInfo = ValueNotifier(
      const QuizPageInfo(normalKeyboard: false),
    );
    const quizInfo = QuizInfo(
      quizType: quizType,
      quizProcess: QuizProcessType.failure,
    );
    const wordInput = WordInput(
      wordsList: [
        ['フ', 'シ', 'ギ', 'ダ', 'ネ'],
      ],
      wordsResultList: [
        [
          WordNameState.notMatch,
          WordNameState.notMatch,
          WordNameState.hit,
          WordNameState.match,
        ],
      ],
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          quizOverride(
            quizType: quizType,
            wordInput: wordInput,
            quizInfo: quizInfo,
          ),
          settingsOverride(inputType: InputTypes.switching),
        ],
        child: MaterialApp(
          home: QuizType(
            quizType: quizType,
            child: Scaffold(body: WordQuizLayout(quizPageInfo: quizPageInfo)),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(KeyboardSwitchButton), findsOneWidget);
    expect(find.byType(AnswerButton), findsOneWidget);
    expect(find.byType(RetireButton), findsNothing);
    expect(find.byType(GiveUpButton), findsNothing);
    expect(find.byType(NextQuizButton), findsNothing);
    expect(find.byType(RestartButton), findsOneWidget);
    expect(find.byType(ResultButton), findsOneWidget);
    expect(find.byType(DeleteButton), findsOneWidget);
    expect(find.byType(WordKeyboard), findsOneWidget);
    expect(find.byType(EnterButton), findsOneWidget);
    expect(find.byType(QuizFooterInfo), findsOneWidget);
  });

  testWidgets('切り替えモード/endless/quit', (tester) async {
    const quizType = QuizTypes.endless;
    const quizInfo = QuizInfo(
      quizType: quizType,
      quizProcess: QuizProcessType.quit,
    );
    const wordInput = WordInput(
      wordsList: [
        ['フ', 'シ', 'ギ', 'ダ', 'ネ'],
      ],
      wordsResultList: [
        [
          WordNameState.notMatch,
          WordNameState.notMatch,
          WordNameState.hit,
          WordNameState.match,
        ],
      ],
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          quizOverride(
            quizType: quizType,
            wordInput: wordInput,
            quizInfo: quizInfo,
          ),
          settingsOverride(inputType: InputTypes.switching),
        ],
        child: MaterialApp(
          home: QuizType(
            quizType: quizType,
            child: Scaffold(
              body: WordQuizLayout(
                quizPageInfo: ValueNotifier(
                  const QuizPageInfo(normalKeyboard: false),
                ),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(KeyboardSwitchButton), findsOneWidget);
    expect(find.byType(AnswerButton), findsNothing);
    expect(find.byType(RetireButton), findsNothing);
    expect(find.byType(GiveUpButton), findsNothing);
    expect(find.byType(NextQuizButton), findsNothing);
    expect(find.byType(RestartButton), findsOneWidget);
    expect(find.byType(ResultButton), findsOneWidget);
    expect(find.byType(DeleteButton), findsOneWidget);
    expect(find.byType(WordKeyboard), findsOneWidget);
    expect(find.byType(EnterButton), findsOneWidget);
    expect(find.byType(QuizFooterInfo), findsOneWidget);
  });

  testWidgets('全ダイアログ表示', (tester) async {
    const quizType = QuizTypes.endless;
    final quizPageInfo = ValueNotifier(
      const QuizPageInfo(
        normalKeyboard: false,
        showAnswer: true,
        showStatistics: true,
        showQuizSelection: true,
        showResult: true,
        showQuizChanged: true,
      ),
    );
    const quizInfo = QuizInfo(
      quizType: quizType,
      quizProcess: QuizProcessType.quit,
    );
    const wordInput = WordInput(
      wordsList: [
        ['フ', 'シ', 'ギ', 'ダ', 'ネ'],
      ],
      wordsResultList: [
        [
          WordNameState.notMatch,
          WordNameState.notMatch,
          WordNameState.hit,
          WordNameState.match,
        ],
      ],
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appPropertyOverride(parentalControl: false),
          quizOverride(
            quizType: quizType,
            wordInput: wordInput,
            quizInfo: quizInfo,
          ),
          settingsOverride(
            inputType: InputTypes.switching,
            quizRange: diamondPearl,
          ),
        ],
        child: MaterialApp(
          home: QuizType(
            quizType: quizType,
            child: Scaffold(body: WordQuizLayout(quizPageInfo: quizPageInfo)),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(AnswerView), findsOneWidget);
    expect(find.byType(StatisticsView), findsOneWidget);
    expect(find.byType(QuizSelectionView), findsOneWidget);
    expect(find.byType(ResultView), findsOneWidget);
    expect(find.byType(QuizChangedView), findsOneWidget);

    await tester.binding.setSurfaceSize(const Size(1000, 230));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });
}
