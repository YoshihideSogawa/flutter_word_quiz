// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hive_box_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// [Box]を取得します。

@ProviderFor(hiveBox)
final hiveBoxProvider = HiveBoxFamily._();

/// [Box]を取得します。

final class HiveBoxProvider
    extends
        $FunctionalProvider<
          AsyncValue<Box<dynamic>>,
          Box<dynamic>,
          FutureOr<Box<dynamic>>
        >
    with $FutureModifier<Box<dynamic>>, $FutureProvider<Box<dynamic>> {
  /// [Box]を取得します。
  HiveBoxProvider._({
    required HiveBoxFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'hiveBoxProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$hiveBoxHash();

  @override
  String toString() {
    return r'hiveBoxProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<Box<dynamic>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<Box<dynamic>> create(Ref ref) {
    final argument = this.argument as String;
    return hiveBox(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is HiveBoxProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$hiveBoxHash() => r'e8bc4b7be4bbc41a069ec94ea73154ec9306b2de';

/// [Box]を取得します。

final class HiveBoxFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<Box<dynamic>>, String> {
  HiveBoxFamily._()
    : super(
        retry: null,
        name: r'hiveBoxProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// [Box]を取得します。

  HiveBoxProvider call(String boxName) =>
      HiveBoxProvider._(argument: boxName, from: this);

  @override
  String toString() => r'hiveBoxProvider';
}
