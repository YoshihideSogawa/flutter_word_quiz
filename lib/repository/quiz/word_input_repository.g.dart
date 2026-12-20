// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'word_input_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// 回答の入力データを扱います。

@ProviderFor(WordInputRepository)
final wordInputRepositoryProvider = WordInputRepositoryFamily._();

/// 回答の入力データを扱います。
final class WordInputRepositoryProvider
    extends $AsyncNotifierProvider<WordInputRepository, WordInput?> {
  /// 回答の入力データを扱います。
  WordInputRepositoryProvider._({
    required WordInputRepositoryFamily super.from,
    required QuizTypes super.argument,
  }) : super(
         retry: null,
         name: r'wordInputRepositoryProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$wordInputRepositoryHash();

  @override
  String toString() {
    return r'wordInputRepositoryProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  WordInputRepository create() => WordInputRepository();

  @override
  bool operator ==(Object other) {
    return other is WordInputRepositoryProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$wordInputRepositoryHash() =>
    r'cf1bea7bf2e649f269bdfdc8f9704f0a14067fbb';

/// 回答の入力データを扱います。

final class WordInputRepositoryFamily extends $Family
    with
        $ClassFamilyOverride<
          WordInputRepository,
          AsyncValue<WordInput?>,
          WordInput?,
          FutureOr<WordInput?>,
          QuizTypes
        > {
  WordInputRepositoryFamily._()
    : super(
        retry: null,
        name: r'wordInputRepositoryProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// 回答の入力データを扱います。

  WordInputRepositoryProvider call(QuizTypes quizType) =>
      WordInputRepositoryProvider._(argument: quizType, from: this);

  @override
  String toString() => r'wordInputRepositoryProvider';
}

/// 回答の入力データを扱います。

abstract class _$WordInputRepository extends $AsyncNotifier<WordInput?> {
  late final _$args = ref.$arg as QuizTypes;
  QuizTypes get quizType => _$args;

  FutureOr<WordInput?> build(QuizTypes quizType);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<WordInput?>, WordInput?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<WordInput?>, WordInput?>,
              AsyncValue<WordInput?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
