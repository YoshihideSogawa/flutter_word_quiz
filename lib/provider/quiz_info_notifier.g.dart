// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quiz_info_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// 問題情報に関するNotifierです。

@ProviderFor(QuizInfoNotifier)
final quizInfoNotifierProvider = QuizInfoNotifierFamily._();

/// 問題情報に関するNotifierです。
final class QuizInfoNotifierProvider
    extends $AsyncNotifierProvider<QuizInfoNotifier, QuizInfo> {
  /// 問題情報に関するNotifierです。
  QuizInfoNotifierProvider._({
    required QuizInfoNotifierFamily super.from,
    required QuizTypes super.argument,
  }) : super(
         retry: null,
         name: r'quizInfoNotifierProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$quizInfoNotifierHash();

  @override
  String toString() {
    return r'quizInfoNotifierProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  QuizInfoNotifier create() => QuizInfoNotifier();

  @override
  bool operator ==(Object other) {
    return other is QuizInfoNotifierProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$quizInfoNotifierHash() => r'6b7cd2cca13f462766a2ed4814e052d84e1ed5d6';

/// 問題情報に関するNotifierです。

final class QuizInfoNotifierFamily extends $Family
    with
        $ClassFamilyOverride<
          QuizInfoNotifier,
          AsyncValue<QuizInfo>,
          QuizInfo,
          FutureOr<QuizInfo>,
          QuizTypes
        > {
  QuizInfoNotifierFamily._()
    : super(
        retry: null,
        name: r'quizInfoNotifierProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// 問題情報に関するNotifierです。

  QuizInfoNotifierProvider call(QuizTypes quizType) =>
      QuizInfoNotifierProvider._(argument: quizType, from: this);

  @override
  String toString() => r'quizInfoNotifierProvider';
}

/// 問題情報に関するNotifierです。

abstract class _$QuizInfoNotifier extends $AsyncNotifier<QuizInfo> {
  late final _$args = ref.$arg as QuizTypes;
  QuizTypes get quizType => _$args;

  FutureOr<QuizInfo> build(QuizTypes quizType);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<QuizInfo>, QuizInfo>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<QuizInfo>, QuizInfo>,
              AsyncValue<QuizInfo>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
