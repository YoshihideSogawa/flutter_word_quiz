// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'parental_gate_page_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// ペアレンタルゲートのProviderです。

@ProviderFor(ParentalGatePageNotifier)
final parentalGatePageNotifierProvider = ParentalGatePageNotifierProvider._();

/// ペアレンタルゲートのProviderです。
final class ParentalGatePageNotifierProvider
    extends $NotifierProvider<ParentalGatePageNotifier, ParentalGatePageInfo> {
  /// ペアレンタルゲートのProviderです。
  ParentalGatePageNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'parentalGatePageNotifierProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$parentalGatePageNotifierHash();

  @$internal
  @override
  ParentalGatePageNotifier create() => ParentalGatePageNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ParentalGatePageInfo value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ParentalGatePageInfo>(value),
    );
  }
}

String _$parentalGatePageNotifierHash() =>
    r'4086eeedfc2220bdc951a5a0c5b74afc612b5025';

/// ペアレンタルゲートのProviderです。

abstract class _$ParentalGatePageNotifier
    extends $Notifier<ParentalGatePageInfo> {
  ParentalGatePageInfo build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<ParentalGatePageInfo, ParentalGatePageInfo>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ParentalGatePageInfo, ParentalGatePageInfo>,
              ParentalGatePageInfo,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
