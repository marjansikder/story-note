import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

/// Auth service using google_sign_in 7.x API.
///
/// Breaking changes in v7 (compared to v6):
///  * `GoogleSignIn` is a singleton (`GoogleSignIn.instance`); `initialize()`
///    must be called once before any other method.
///  * `signIn()` was removed — use `authenticate()`, which throws a
///    [GoogleSignInException] instead of returning `null` when canceled.
///  * `GoogleSignInAuthentication` no longer exposes `accessToken`; only
///    `idToken` is available, which is what Firebase needs.
///  * `authenticationEvents` is a [Stream], not a future.
class AuthService {
  AuthService({
    FirebaseAuth? firebaseAuth,
    GoogleSignIn? googleSignIn,
  })  : _auth = firebaseAuth ?? FirebaseAuth.instance,
        _googleSignIn = googleSignIn ?? GoogleSignIn.instance;

  final FirebaseAuth _auth;
  final GoogleSignIn _googleSignIn;
  bool _initialized = false;

  Stream<User?> authStateChanges() => _auth.authStateChanges();

  Future<UserCredential> signInWithGoogle() async {
    final account = await _authenticate();

    final String? idToken = account.authentication.idToken;
    if (idToken == null) {
      throw FirebaseAuthException(
        code: 'ERROR_MISSING_ID_TOKEN',
        message: 'Google sign-in returned no ID token. '
            'On Android, ensure google-services.json contains a web OAuth '
            'client (client_type: 3) entry.',
      );
    }

    final credential = GoogleAuthProvider.credential(idToken: idToken);
    return _auth.signInWithCredential(credential);
  }

  /// Ensures the plugin is initialized, then runs the interactive sign-in.
  ///
  /// Must be called from a user interaction (button press) on Android.
  Future<GoogleSignInAccount> _authenticate() async {
    if (!_initialized) {
      await _googleSignIn.initialize();
      _initialized = true;
    }

    try {
      return await _googleSignIn.authenticate();
    } on GoogleSignInException catch (e) {
      // Map "user canceled" to the same error the old API surfaced, so the
      // UI can distinguish it from a real failure.
      if (e.code == GoogleSignInExceptionCode.canceled) {
        throw FirebaseAuthException(
          code: 'ERROR_ABORTED_BY_USER',
          message: 'Sign in aborted by user',
        );
      }
      rethrow;
    }
  }

  Future<void> signOut() async {
    // google_sign_in requires initialize() before signOut(); skip it if the
    // user never attempted a sign-in in this session.
    if (_initialized) {
      try {
        await _googleSignIn.signOut();
      } finally {
        await _auth.signOut();
      }
    } else {
      await _auth.signOut();
    }
  }
}
