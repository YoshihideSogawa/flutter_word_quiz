// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quiz_info_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(QuizInfoRepository)
final quizInfoRepositoryProvider = QuizInfoRepositoryFamily._();

final class QuizInfoRepositoryProvider
    extends $AsyncNotifierProvider<QuizInfoRepository, QuizInfo?> {
  QuizInfoRepositoryProvider._({
    required QuizInfoRepositoryFamily super.from,
    required QuizTypes super.argument,
  }) : super(
         retry: null,
         name: r'quizInfoRepositoryProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$quizInfoRepositoryHash();

  @override
  String toString() {
    return r'quizInfoRepositoryProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  QuizInfoRepository create() => QuizInfoRepository();

  @override
  bool operator ==(Object other) {
    return other is QuizInfoRepositoryProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$quizInfoRepositoryHash() =>
    r'e492209b2f7a1aa058c4e78169682a86271ff36e';

final class QuizInfoRepositoryFamily extends $Family
    with
        $ClassFamilyOverride<
          QuizInfoRepository,
          AsyncValue<QuizInfo?>,
          QuizInfo?,
          FutureOr<QuizInfo?>,
          QuizTypes
        > {
  QuizInfoRepositoryFamily._()
    : super(
        retry: null,
        name: r'quizInfoRepositoryProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  QuizInfoRepositoryProvider call(QuizTypes quizType) =>
      QuizInfoRepositoryProvider._(argument: quizType, from: this);

  @override
  String toString() => r'quizInfoRepositoryProvider';
}

abstract class _$QuizInfoRepository extends $AsyncNotifier<QuizInfo?> {
  late final _$args = ref.$arg as QuizTypes;
  QuizTypes get quizType => _$args;

  FutureOr<QuizInfo?> build(QuizTypes quizType);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<QuizInfo?>, QuizInfo?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<QuizInfo?>, QuizInfo?>,
              AsyncValue<QuizInfo?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
