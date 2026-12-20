// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'monster_list_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// [Monster]データに関するRepositoryです。

@ProviderFor(MonsterListRepository)
final monsterListRepositoryProvider = MonsterListRepositoryProvider._();

/// [Monster]データに関するRepositoryです。
final class MonsterListRepositoryProvider
    extends $AsyncNotifierProvider<MonsterListRepository, List<Monster>> {
  /// [Monster]データに関するRepositoryです。
  MonsterListRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'monsterListRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$monsterListRepositoryHash();

  @$internal
  @override
  MonsterListRepository create() => MonsterListRepository();
}

String _$monsterListRepositoryHash() =>
    r'1ad953bcdd45c3236b58598554472e7afe84e9bb';

/// [Monster]データに関するRepositoryです。

abstract class _$MonsterListRepository extends $AsyncNotifier<List<Monster>> {
  FutureOr<List<Monster>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<List<Monster>>, List<Monster>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<Monster>>, List<Monster>>,
              AsyncValue<List<Monster>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
