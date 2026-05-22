import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../repositories/village_repository.dart';
import '../repositories/auth_repository.dart';

final Provider<Dio> dioProvider = Provider<Dio>((ref) {
  final dio = Dio(BaseOptions(baseUrl: 'http://localhost:8080/api/v1'));

  dio.interceptors.add(
    InterceptorsWrapper(
      onRequest: (options, handler) {
        // Call the static method directly.
        // No Riverpod lookup, meaning NO circular dependency loop!
        final token = AuthRepository.getCurrentToken();

        if (token != null) {
          options.headers['Authorization'] = 'Bearer $token';
        }
        return handler.next(options);
      },
      onError: (e, handler) {
        print('SERVER ERROR DATA: ${e.response?.data}');
        return handler.next(e);
      },
    ),
  );

  return dio;
});

final villageRepositoryProvider = Provider((ref) {
  final dio = ref.watch(dioProvider);
  return VillageRepository(dio);
});

final authRepositoryProvider = Provider((ref) {
  final dio = ref.watch(dioProvider);
  return AuthRepository(dio);
});
