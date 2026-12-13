// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'phone_import_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Whether this is an Android TV: the only place a phone can send a link to the app.

@ProviderFor(isAndroidTv)
final isAndroidTvProvider = IsAndroidTvProvider._();

/// Whether this is an Android TV: the only place a phone can send a link to the app.

final class IsAndroidTvProvider
    extends $FunctionalProvider<AsyncValue<bool>, bool, FutureOr<bool>>
    with $FutureModifier<bool>, $FutureProvider<bool> {
  /// Whether this is an Android TV: the only place a phone can send a link to the app.
  IsAndroidTvProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'isAndroidTvProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$isAndroidTvHash();

  @$internal
  @override
  $FutureProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<bool> create(Ref ref) {
    return isAndroidTv(ref);
  }
}

String _$isAndroidTvHash() => r'5715904c4842f7c59dc507217e56598265df53da';

/// The page a phone sends a link to, served while something watches this: the add profile sheet
/// on Android TV. It closes with the sheet, so each opening has a new address and secret.

@ProviderFor(PhoneImport)
final phoneImportProvider = PhoneImportProvider._();

/// The page a phone sends a link to, served while something watches this: the add profile sheet
/// on Android TV. It closes with the sheet, so each opening has a new address and secret.
final class PhoneImportProvider
    extends $AsyncNotifierProvider<PhoneImport, PhoneImportState> {
  /// The page a phone sends a link to, served while something watches this: the add profile sheet
  /// on Android TV. It closes with the sheet, so each opening has a new address and secret.
  PhoneImportProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'phoneImportProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$phoneImportHash();

  @$internal
  @override
  PhoneImport create() => PhoneImport();
}

String _$phoneImportHash() => r'4a8a4d99ae09785228feb512ab48265bab0866ca';

/// The page a phone sends a link to, served while something watches this: the add profile sheet
/// on Android TV. It closes with the sheet, so each opening has a new address and secret.

abstract class _$PhoneImport extends $AsyncNotifier<PhoneImportState> {
  FutureOr<PhoneImportState> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<PhoneImportState>, PhoneImportState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<PhoneImportState>, PhoneImportState>,
              AsyncValue<PhoneImportState>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
