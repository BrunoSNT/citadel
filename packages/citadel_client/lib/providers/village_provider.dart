import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:citadel_shared/models/village_state.dart';
import 'repositories.dart';

part 'village_provider.g.dart';

@riverpod
class Village extends _$Village {
  @override
  FutureOr<VillageState?> build(String villageId) async {
    // 'ref' and the argument (villageId) are now perfectly mapped
    final repo = ref.read(villageRepositoryProvider);
    return await repo.fetchVillage(villageId);
  }

  Future<void> investLocalTech(String techId) async {
    // The villageId is automatically available as 'this.villageId'
    // or just 'villageId' depending on the generated mixin.
    print("Upgrading $techId in village $villageId");
  }
}
