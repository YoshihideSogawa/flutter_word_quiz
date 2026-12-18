// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'word_input_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// 文字入力に関する処理を行います。

@ProviderFor(WordInputNotifier)
final wordInputNotifierProvider = WordInputNotifierFamily._();

/// 文字入力に関する処理を行います。
final class WordInputNotifierProvider
    extends $AsyncNotifierProvider<WordInputNotifier, WordInput> {
  /// 文字入力に関する処理を行います。
  WordInputNotifierProvider._({
    required WordInputNotifierFamily super.from,
    required QuizTypes super.argument,
  }) : super(
         retry: null,
         name: r'wordInputNotifierProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$wordInputNotifierHash();

  @override
  String toString() {
    return r'wordInputNotifierProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  WordInputNotifier create() => WordInputNotifier();

  @override
  bool operator ==(Object other) {
    return other is WordInputNotifierProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$wordInputNotifierHash() => r'dd62a759ea214388306ffafed4e13801d54f6da9';

/// 文字入力に関する処理を行います。

final class WordInputNotifierFamily extends $Family
    with
        $ClassFamilyOverride<
          WordInputNotifier,
          AsyncValue<WordInput>,
          WordInput,
          FutureOr<WordInput>,
          QuizTypes
        > {
  WordInputNotifierFamily._()
    : super(
        retry: null,
        name: r'wordInputNotifierProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// 文字入力に関する処理を行います。

  WordInputNotifierProvider call(QuizTypes quizType) =>
      WordInputNotifierProvider._(argument: quizType, from: this);

  @override
  String toString() => r'wordInputNotifierProvider';
}

/// 文字入力に関する処理を行います。

abstract class _$WordInputNotifier extends $AsyncNotifier<WordInput> {
  late final _$args = ref.$arg as QuizTypes;
  QuizTypes get quizType => _$args;

  FutureOr<WordInput> build(QuizTypes quizType);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<WordInput>, WordInput>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<WordInput>, WordInput>,
              AsyncValue<WordInput>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
