import 'package:book_shop/core/failure.dart';
import 'package:book_shop/domain/entities/user.dart';
import 'package:book_shop/domain/repositories/auth_repositories.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthRepositoryImpl implements AuthRepository {
  final _auth = FirebaseAuth.instance;
  final _gsi = GoogleSignIn.instance;

  UserEntity _toEntity(User u) => UserEntity(
    uid: u.uid,
    email: u.email,
    name: u.displayName,
    photoUrl: u.photoURL,
    emailVerified: u.emailVerified,
  );

  @override
  Stream<UserEntity?> authChanges() {
    return _auth.authStateChanges().map(
      (u) => u == null ? null : _toEntity(u),
    );
  }

  @override
  Future<UserEntity> reloadAndGetCurrentUser() async {
    final u = _auth.currentUser;
    if (u == null) {
      return Future.error(
        Failure(
          'No user is currently signed in',
          'NO_CURRENT_USER',
        ),
      );
    }
    await u.reload();
    return _toEntity(_auth.currentUser!);
  }

  @override
  Future<void> sendEmailVerification() async {
    final u = _auth.currentUser;
    if (u != null && !u.emailVerified) {
      await u.sendEmailVerification();
    } else {
      return Future.error(
        Failure(
          'No user is signed in or email is already verified',
          'EMAIL_VERIFICATION_NOT_SENT',
        ),
      );
    }
  }

  @override
  Future<UserEntity> signInWithEmail({
    required String email,
    required String password,
  }) async {
    final uc = await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    return _toEntity(uc.user!);
  }

  @override
  Future<UserEntity> signInWithGoogle() async {
    try {
      GoogleSignInAccount? account = await _gsi
          .attemptLightweightAuthentication();

      if (account == null && _gsi.supportsAuthenticate()) {
        account = await _gsi.authenticate();
      }
      if (account == null) {
        throw Exception('Sign in aborted by user');
      }

      final tokens = account.authentication;
      final idToken = tokens.idToken;
      if (idToken == null) {
        throw FirebaseAuthException(
          code: 'MISSING_ID_TOKEN',
          message:
              'GoogleSignIn missing idToken. Check serverClientId/clientId.',
        );
      }

      final cred = GoogleAuthProvider.credential(
        idToken: idToken,
      );
      final userCred = await _auth.signInWithCredential(
        cred,
      );
      return _toEntity(userCred.user!);
    } on FirebaseAuthException catch (e) {
      return Future.error(
        Failure(e.message ?? 'An error occurred', e.code),
      );
    } catch (e) {
      return Future.error(
        Failure(e.toString(), 'UNKNOWN_ERROR'),
      );
    }
  }

  @override
  Future<void> signOut() async {
    await _gsi.signOut();
    await _auth.signOut();
  }

  @override
  Future<UserEntity> signUpWithEmail({
    required String email,
    required String password,
  }) async {
    final uc = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    try {
      await uc.user!.sendEmailVerification();
    } catch (e) {
      return Future.error(
        Failure(
          'Could not send verification email',
          'EMAIL_VERIFICATION_FAILED',
        ),
      );
    }
    return _toEntity(uc.user!);
  }
}
