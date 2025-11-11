import 'package:book_shop/core/failure.dart';
import 'package:get/get.dart';
import 'package:book_shop/domain/repositories/auth_repositories.dart';
import 'package:book_shop/domain/entities/user.dart';

class AuthController extends GetxController {
  final AuthRepository authRepository;

  final Rxn<UserEntity> user = Rxn<UserEntity>();
  final loading = false.obs;
  final RxString error = ''.obs;
  final rememberme = false.obs;

  final isLogin = true.obs;

  AuthController({required this.authRepository});

  @override
  void onInit() {
    super.onInit();
    authRepository.authChanges().listen(
      (u) => user.value = u,
    );
  }

  void toggleRememberMe(bool? v) =>
      rememberme.value = v ?? false;

  void toggleLogin(bool? v) => isLogin.value = v ?? false;

  Future<void> signInWithGoogle() async {
    await _run(() => authRepository.signInWithGoogle());
  }

  Future<void> signInWithEmail({
    required String email,
    required String password,
  }) async {
    await _run(
      () => authRepository.signInWithEmail(
        email: email,
        password: password,
      ),
    );
  }

  Future<void> signUpWithEmail({
    required String email,
    required String password,
  }) async {
    await _run(
      () => authRepository.signUpWithEmail(
        email: email,
        password: password,
      ),
    );
  }

  Future<void> resendEmailVerification() async {
    loading.value = true;
    error.value = '';
    try {
      await authRepository.sendEmailVerification();
    } catch (e) {
      error.value = toString();
    } finally {
      loading.value = false;
    }
  }

  Future<void> refreshUser() async {
    loading.value = true;
    error.value = '';
    try {
      await authRepository.reloadAndGetCurrentUser();
    } catch (e) {
      error.value = toString();
    } finally {
      loading.value = false;
    }
  }

  Future<void> signOut() => authRepository.signOut();

  Future<void> _run(
    Future<UserEntity> Function() task,
  ) async {
    loading.value = true;
    error.value = '';
    try {
      final u = await task();
      user.value = u;
    } catch (e) {
      error.value = e is Failure ? e.message : e.toString();
    } finally {
      loading.value = false;
    }
  }
}
