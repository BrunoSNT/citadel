import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'repositories.dart'; // Assuming your repo is defined here

part 'user_villages_provider.g.dart';

@riverpod
class UserVillages extends _$UserVillages {
  @override
  Future<List<String>> build() async {
    // In a real flow, this calls the /api/v1/villages endpoint
    final repo = ref.read(villageRepositoryProvider);
    final villages = await repo.getMyVillages();
    return villages.map((v) => v.id).toList();
  }

  Future<void> createFirstVillage() async {
    state = const AsyncLoading();
    try {
      final repo = ref.read(villageRepositoryProvider);
      await repo.createInitialVillage(name: "New Citadel");
      // Refresh the list from the server
      ref.invalidateSelf();
    } catch (e) {
      state = AsyncError(e, StackTrace.current);
    }
  }
}
