import 'package:dio/dio.dart';
import 'package:citadel_shared/models/village_state.dart';

class VillageRepository {
  final Dio _dio;
  VillageRepository(this._dio);

  // FETCH ALL FOR USER
  Future<List<VillageState>> getMyVillages() async {
    final response = await _dio.get('/villages');
    final List data = response.data;
    return data.map((json) => VillageState.fromJson(json)).toList();
  }

  // CREATE NEW
  Future<void> createInitialVillage({required String name}) async {
    await _dio.post('/villages', data: {'name': name});
  }

  // FETCH SINGLE
  Future<VillageState?> fetchVillage(String id) async {
    final response = await _dio.get('/villages/$id');
    return VillageState.fromJson(response.data);
  }
}
