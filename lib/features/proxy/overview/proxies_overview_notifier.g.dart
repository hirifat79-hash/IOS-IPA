// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'proxies_overview_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ProxiesSortNotifier)
final proxiesSortNotifierProvider = ProxiesSortNotifierProvider._();

final class ProxiesSortNotifierProvider
    extends $NotifierProvider<ProxiesSortNotifier, ProxiesSort> {
  ProxiesSortNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'proxiesSortNotifierProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$proxiesSortNotifierHash();

  @$internal
  @override
  ProxiesSortNotifier create() => ProxiesSortNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ProxiesSort value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ProxiesSort>(value),
    );
  }
}

String _$proxiesSortNotifierHash() =>
    r'cf279518d5aa1b2d039853ef1bc0fe8c21238fd0';

abstract class _$ProxiesSortNotifier extends $Notifier<ProxiesSort> {
  ProxiesSort build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<ProxiesSort, ProxiesSort>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ProxiesSort, ProxiesSort>,
              ProxiesSort,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(ProxyPingStyleNotifier)
final proxyPingStyleNotifierProvider = ProxyPingStyleNotifierProvider._();

final class ProxyPingStyleNotifierProvider
    extends $NotifierProvider<ProxyPingStyleNotifier, ProxyPingStyle> {
  ProxyPingStyleNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'proxyPingStyleNotifierProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$proxyPingStyleNotifierHash();

  @$internal
  @override
  ProxyPingStyleNotifier create() => ProxyPingStyleNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ProxyPingStyle value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ProxyPingStyle>(value),
    );
  }
}

String _$proxyPingStyleNotifierHash() =>
    r'7971a982870fe32be17478b68c104a27a0705b55';

abstract class _$ProxyPingStyleNotifier extends $Notifier<ProxyPingStyle> {
  ProxyPingStyle build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<ProxyPingStyle, ProxyPingStyle>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ProxyPingStyle, ProxyPingStyle>,
              ProxyPingStyle,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(ProxiesOverviewNotifier)
final proxiesOverviewNotifierProvider = ProxiesOverviewNotifierProvider._();

final class ProxiesOverviewNotifierProvider
    extends $StreamNotifierProvider<ProxiesOverviewNotifier, OutboundGroup?> {
  ProxiesOverviewNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'proxiesOverviewNotifierProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$proxiesOverviewNotifierHash();

  @$internal
  @override
  ProxiesOverviewNotifier create() => ProxiesOverviewNotifier();
}

String _$proxiesOverviewNotifierHash() =>
    r'17c2ec6761fa963cd7aff69f76d4eb6097ad7671';

abstract class _$ProxiesOverviewNotifier
    extends $StreamNotifier<OutboundGroup?> {
  Stream<OutboundGroup?> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<OutboundGroup?>, OutboundGroup?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<OutboundGroup?>, OutboundGroup?>,
              AsyncValue<OutboundGroup?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
