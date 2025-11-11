import 'package:book_shop/domain/entities/user.dart';

abstract class AuthRepository {
  Stream<UserEntity?> authChanges();
  Future<UserEntity> signInWithGoogle();
  Future<UserEntity> signInWithEmail({required String email, required String password});
  Future<UserEntity> signUpWithEmail({required String email, required String password});
  Future<void> sendEmailVerification();
  Future<UserEntity> reloadAndGetCurrentUser();
  Future<void> signOut();
}