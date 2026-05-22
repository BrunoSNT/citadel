import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:citadel_shared/models/user.dart';
import 'repositories.dart';

part 'auth_provider.g.dart';

@riverpod
class Auth extends _$Auth {
  @override
  FutureOr<User?> build() => null;

  Future<void> login(String username, String password) async {
    state = const AsyncLoading();

    // 1. Get the full response (User + Token)
    final response = await ref
        .read(authRepositoryProvider)
        .login(username, password);

    state = AsyncData(response?.user);
  }

  Future<void> register(String username, String email, String password) async {
    state = const AsyncLoading();

    final response = await ref
        .read(authRepositoryProvider)
        .register(username, email, password);

    state = AsyncData(response?.user);
  }

  void logout() {
    state = const AsyncData(null);
  }
}
