// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'statistics_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// 統計情報の処理を行います。

@ProviderFor(StatisticsNotifier)
final statisticsNotifierProvider = StatisticsNotifierFamily._();

/// 統計情報の処理を行います。
final class StatisticsNotifierProvider
    extends $AsyncNotifierProvider<StatisticsNotifier, QuizStatistics> {
  /// 統計情報の処理を行います。
  StatisticsNotifierProvider._({
    required StatisticsNotifierFamily super.from,
    required QuizTypes super.argument,
  }) : super(
         retry: null,
         name: r'statisticsNotifierProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$statisticsNotifierHash();

  @override
  String toString() {
    return r'statisticsNotifierProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  StatisticsNotifier create() => StatisticsNotifier();

  @override
  bool operator ==(Object other) {
    return other is StatisticsNotifierProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$statisticsNotifierHash() =>
    r'ac1758712e05379f1d2d3312819de0a12c044405';

/// 統計情報の処理を行います。

final class StatisticsNotifierFamily extends $Family
    with
        $ClassFamilyOverride<
          StatisticsNotifier,
          AsyncValue<QuizStatistics>,
          QuizStatistics,
          FutureOr<QuizStatistics>,
          QuizTypes
        > {
  StatisticsNotifierFamily._()
    : super(
        retry: null,
        name: r'statisticsNotifierProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// 統計情報の処理を行います。

  StatisticsNotifierProvider call(QuizTypes quizType) =>
      StatisticsNotifierProvider._(argument: quizType, from: this);

  @override
  String toString() => r'statisticsNotifierProvider';
}

/// 統計情報の処理を行います。

abstract class _$StatisticsNotifier extends $AsyncNotifier<QuizStatistics> {
  late final _$args = ref.$arg as QuizTypes;
  QuizTypes get quizType => _$args;

  FutureOr<QuizStatistics> build(QuizTypes quizType);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<QuizStatistics>, QuizStatistics>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<QuizStatistics>, QuizStatistics>,
              AsyncValue<QuizStatistics>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
