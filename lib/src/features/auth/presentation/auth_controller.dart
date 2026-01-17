//Viết Auth Controller (Riverpod Logic)
//Đây là cầu nối giữa UI và Repository.

import 'package:rin/src/features/auth/data/auth_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'auth_controller.g.dart';

@riverpod
class AuthController extends _$AuthController {
  @override
  // khoi tao state rong
  FutureOr<void> build() {}

  Future<void> login(String email, String password) async {
    state = const AsyncLoading();

    state = await AsyncValue.guard(() async {
      final authRepo = ref.read(authRepositoryProvider);
      await authRepo.login(email, password);
    });
  }

  Future<void> logOut() async {
    final authRepo = ref.read(authRepositoryProvider);
    await authRepo.signOut();
  }
}
