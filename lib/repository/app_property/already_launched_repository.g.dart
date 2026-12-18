// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'already_launched_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// アプリが1度でも起動済みか取得します。

@ProviderFor(AlreadyLaunchedRepository)
final alreadyLaunchedRepositoryProvider = AlreadyLaunchedRepositoryProvider._();

/// アプリが1度でも起動済みか取得します。
final class AlreadyLaunchedRepositoryProvider
    extends $AsyncNotifierProvider<AlreadyLaunchedRepository, bool?> {
  /// アプリが1度でも起動済みか取得します。
  AlreadyLaunchedRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'alreadyLaunchedRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$alreadyLaunchedRepositoryHash();

  @$internal
  @override
  AlreadyLaunchedRepository create() => AlreadyLaunchedRepository();
}

String _$alreadyLaunchedRepositoryHash() =>
    r'12a7f3a721356e3b97d821fa9ca0b1012b2b2614';

/// アプリが1度でも起動済みか取得します。

abstract class _$AlreadyLaunchedRepository extends $AsyncNotifier<bool?> {
  FutureOr<bool?> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<bool?>, bool?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<bool?>, bool?>,
              AsyncValue<bool?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
