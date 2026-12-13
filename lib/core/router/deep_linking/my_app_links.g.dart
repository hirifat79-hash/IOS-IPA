// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'my_app_links.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(myAppLinks)
final myAppLinksProvider = MyAppLinksProvider._();

final class MyAppLinksProvider
    extends $FunctionalProvider<AsyncValue<String>, String, Stream<String>>
    with $FutureModifier<String>, $StreamProvider<String> {
  MyAppLinksProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'myAppLinksProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$myAppLinksHash();

  @$internal
  @override
  $StreamProviderElement<String> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<String> create(Ref ref) {
    return myAppLinks(ref);
  }
}

String _$myAppLinksHash() => r'6dc0908f12ad6cda7cf485a869c60f42cc969e69';
