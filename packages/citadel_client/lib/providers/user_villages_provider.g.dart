// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_villages_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(UserVillages)
final userVillagesProvider = UserVillagesProvider._();

final class UserVillagesProvider
    extends $AsyncNotifierProvider<UserVillages, List<String>> {
  UserVillagesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'userVillagesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$userVillagesHash();

  @$internal
  @override
  UserVillages create() => UserVillages();
}

String _$userVillagesHash() => r'17a829b0710fb1e5058a989dbee02f65c320de1b';

abstract class _$UserVillages extends $AsyncNotifier<List<String>> {
  FutureOr<List<String>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<List<String>>, List<String>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<String>>, List<String>>,
              AsyncValue<List<String>>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
