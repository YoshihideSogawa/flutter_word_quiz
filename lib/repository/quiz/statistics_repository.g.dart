// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'statistics_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// 問題の成績などを扱います。

@ProviderFor(StatisticsRepository)
final statisticsRepositoryProvider = StatisticsRepositoryFamily._();

/// 問題の成績などを扱います。
final class StatisticsRepositoryProvider
    extends $AsyncNotifierProvider<StatisticsRepository, QuizStatistics?> {
  /// 問題の成績などを扱います。
  StatisticsRepositoryProvider._({
    required StatisticsRepositoryFamily super.from,
    required QuizTypes super.argument,
  }) : super(
         retry: null,
         name: r'statisticsRepositoryProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$statisticsRepositoryHash();

  @override
  String toString() {
    return r'statisticsRepositoryProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  StatisticsRepository create() => StatisticsRepository();

  @override
  bool operator ==(Object other) {
    return other is StatisticsRepositoryProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$statisticsRepositoryHash() =>
    r'b687f105ae21d0fe556d1bc21ff412840e50c20e';

/// 問題の成績などを扱います。

final class StatisticsRepositoryFamily extends $Family
    with
        $ClassFamilyOverride<
          StatisticsRepository,
          AsyncValue<QuizStatistics?>,
          QuizStatistics?,
          FutureOr<QuizStatistics?>,
          QuizTypes
        > {
  StatisticsRepositoryFamily._()
    : super(
        retry: null,
        name: r'statisticsRepositoryProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// 問題の成績などを扱います。

  StatisticsRepositoryProvider call(QuizTypes quizType) =>
      StatisticsRepositoryProvider._(argument: quizType, from: this);

  @override
  String toString() => r'statisticsRepositoryProvider';
}

/// 問題の成績などを扱います。

abstract class _$StatisticsRepository extends $AsyncNotifier<QuizStatistics?> {
  late final _$args = ref.$arg as QuizTypes;
  QuizTypes get quizType => _$args;

  FutureOr<QuizStatistics?> build(QuizTypes quizType);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<QuizStatistics?>, QuizStatistics?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<QuizStatistics?>, QuizStatistics?>,
              AsyncValue<QuizStatistics?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
