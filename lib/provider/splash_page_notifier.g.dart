// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'splash_page_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// スプラッシュページの処理を行います。

@ProviderFor(SplashPageNotifier)
final splashPageNotifierProvider = SplashPageNotifierProvider._();

/// スプラッシュページの処理を行います。
final class SplashPageNotifierProvider
    extends $AsyncNotifierProvider<SplashPageNotifier, SplashPageInfo> {
  /// スプラッシュページの処理を行います。
  SplashPageNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'splashPageNotifierProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$splashPageNotifierHash();

  @$internal
  @override
  SplashPageNotifier create() => SplashPageNotifier();
}

String _$splashPageNotifierHash() =>
    r'2e494478d0c05e28a0e957637daf169b68721979';

/// スプラッシュページの処理を行います。

abstract class _$SplashPageNotifier extends $AsyncNotifier<SplashPageInfo> {
  FutureOr<SplashPageInfo> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<SplashPageInfo>, SplashPageInfo>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<SplashPageInfo>, SplashPageInfo>,
              AsyncValue<SplashPageInfo>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
