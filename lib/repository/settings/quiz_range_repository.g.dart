// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quiz_range_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// クイズの出題範囲の処理を行います。

@ProviderFor(QuizRangeRepository)
final quizRangeRepositoryProvider = QuizRangeRepositoryProvider._();

/// クイズの出題範囲の処理を行います。
final class QuizRangeRepositoryProvider
    extends $AsyncNotifierProvider<QuizRangeRepository, QuizRange> {
  /// クイズの出題範囲の処理を行います。
  QuizRangeRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'quizRangeRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$quizRangeRepositoryHash();

  @$internal
  @override
  QuizRangeRepository create() => QuizRangeRepository();
}

String _$quizRangeRepositoryHash() =>
    r'57c173bef70dd8ddcb52640b8003db97bfa2ae45';

/// クイズの出題範囲の処理を行います。

abstract class _$QuizRangeRepository extends $AsyncNotifier<QuizRange> {
  FutureOr<QuizRange> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<QuizRange>, QuizRange>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<QuizRange>, QuizRange>,
              AsyncValue<QuizRange>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
