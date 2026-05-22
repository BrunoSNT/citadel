// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'village_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(Village)
final villageProvider = VillageFamily._();

final class VillageProvider
    extends $AsyncNotifierProvider<Village, VillageState?> {
  VillageProvider._({
    required VillageFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'villageProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$villageHash();

  @override
  String toString() {
    return r'villageProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  Village create() => Village();

  @override
  bool operator ==(Object other) {
    return other is VillageProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$villageHash() => r'fd8b12b3a61adfd6b029b7793d8637d68103b5ff';

final class VillageFamily extends $Family
    with
        $ClassFamilyOverride<
          Village,
          AsyncValue<VillageState?>,
          VillageState?,
          FutureOr<VillageState?>,
          String
        > {
  VillageFamily._()
    : super(
        retry: null,
        name: r'villageProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  VillageProvider call(String villageId) =>
      VillageProvider._(argument: villageId, from: this);

  @override
  String toString() => r'villageProvider';
}

abstract class _$Village extends $AsyncNotifier<VillageState?> {
  late final _$args = ref.$arg as String;
  String get villageId => _$args;

  FutureOr<VillageState?> build(String villageId);
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<VillageState?>, VillageState?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<VillageState?>, VillageState?>,
              AsyncValue<VillageState?>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, () => build(_$args));
  }
}
