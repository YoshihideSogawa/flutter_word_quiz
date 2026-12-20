// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'input_type_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// 入力タイプの設定です。

@ProviderFor(InputTypeRepository)
final inputTypeRepositoryProvider = InputTypeRepositoryProvider._();

/// 入力タイプの設定です。
final class InputTypeRepositoryProvider
    extends $AsyncNotifierProvider<InputTypeRepository, InputTypes> {
  /// 入力タイプの設定です。
  InputTypeRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'inputTypeRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$inputTypeRepositoryHash();

  @$internal
  @override
  InputTypeRepository create() => InputTypeRepository();
}

String _$inputTypeRepositoryHash() =>
    r'd262f5cafe4dd12d2bc0687e3bbf6fdbff93b4fb';

/// 入力タイプの設定です。

abstract class _$InputTypeRepository extends $AsyncNotifier<InputTypes> {
  FutureOr<InputTypes> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<InputTypes>, InputTypes>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<InputTypes>, InputTypes>,
              AsyncValue<InputTypes>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
