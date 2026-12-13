// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profiles_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ProfilesSortNotifier)
final profilesSortNotifierProvider = ProfilesSortNotifierProvider._();

final class ProfilesSortNotifierProvider
    extends
        $NotifierProvider<
          ProfilesSortNotifier,
          ({ProfilesSort by, SortMode mode})
        > {
  ProfilesSortNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'profilesSortNotifierProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$profilesSortNotifierHash();

  @$internal
  @override
  ProfilesSortNotifier create() => ProfilesSortNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(({ProfilesSort by, SortMode mode}) value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<({ProfilesSort by, SortMode mode})>(
        value,
      ),
    );
  }
}

String _$profilesSortNotifierHash() =>
    r'06e875afad418de860324c11276073bb1ff3816e';

abstract class _$ProfilesSortNotifier
    extends $Notifier<({ProfilesSort by, SortMode mode})> {
  ({ProfilesSort by, SortMode mode}) build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<
              ({ProfilesSort by, SortMode mode}),
              ({ProfilesSort by, SortMode mode})
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                ({ProfilesSort by, SortMode mode}),
                ({ProfilesSort by, SortMode mode})
              >,
              ({ProfilesSort by, SortMode mode}),
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(ProfilesNotifier)
final profilesNotifierProvider = ProfilesNotifierProvider._();

final class ProfilesNotifierProvider
    extends $StreamNotifierProvider<ProfilesNotifier, List<ProfileEntity>> {
  ProfilesNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'profilesNotifierProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$profilesNotifierHash();

  @$internal
  @override
  ProfilesNotifier create() => ProfilesNotifier();
}

String _$profilesNotifierHash() => r'ec0a91015d80fbb17482432a005f910187256dcf';

abstract class _$ProfilesNotifier extends $StreamNotifier<List<ProfileEntity>> {
  Stream<List<ProfileEntity>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<List<ProfileEntity>>, List<ProfileEntity>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<ProfileEntity>>, List<ProfileEntity>>,
              AsyncValue<List<ProfileEntity>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
