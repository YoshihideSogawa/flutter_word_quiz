// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'clear_quiz_data_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// 問題データを削除します。

@ProviderFor(clearQuizData)
final clearQuizDataProvider = ClearQuizDataFamily._();

/// 問題データを削除します。

final class ClearQuizDataProvider
    extends $FunctionalProvider<AsyncValue<void>, void, FutureOr<void>>
    with $FutureModifier<void>, $FutureProvider<void> {
  /// 問題データを削除します。
  ClearQuizDataProvider._({
    required ClearQuizDataFamily super.from,
    required QuizTypes super.argument,
  }) : super(
         retry: null,
         name: r'clearQuizDataProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$clearQuizDataHash();

  @override
  String toString() {
    return r'clearQuizDataProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<void> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<void> create(Ref ref) {
    final argument = this.argument as QuizTypes;
    return clearQuizData(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is ClearQuizDataProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$clearQuizDataHash() => r'4e3047277752540f5ce613ae5d9632ad9ec8e441';

/// 問題データを削除します。

final class ClearQuizDataFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<void>, QuizTypes> {
  ClearQuizDataFamily._()
    : super(
        retry: null,
        name: r'clearQuizDataProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// 問題データを削除します。

  ClearQuizDataProvider call(QuizTypes quizType) =>
      ClearQuizDataProvider._(argument: quizType, from: this);

  @override
  String toString() => r'clearQuizDataProvider';
}
