// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'parental_control_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// ペアレンタルコントロールを更新します。

@ProviderFor(ParentalControlRepository)
final parentalControlRepositoryProvider = ParentalControlRepositoryProvider._();

/// ペアレンタルコントロールを更新します。
final class ParentalControlRepositoryProvider
    extends $AsyncNotifierProvider<ParentalControlRepository, bool> {
  /// ペアレンタルコントロールを更新します。
  ParentalControlRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'parentalControlRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$parentalControlRepositoryHash();

  @$internal
  @override
  ParentalControlRepository create() => ParentalControlRepository();
}

String _$parentalControlRepositoryHash() =>
    r'd5a2cddb3ae65d1b70223cce4683c770f9318406';

/// ペアレンタルコントロールを更新します。

abstract class _$ParentalControlRepository extends $AsyncNotifier<bool> {
  FutureOr<bool> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<bool>, bool>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<bool>, bool>,
              AsyncValue<bool>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
