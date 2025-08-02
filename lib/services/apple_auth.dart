import 'package:firebase_auth/firebase_auth.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

class AppleAuth {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<User?> signInWithApple() async {
    try {
      final credential = await SignInWithApple.getAppleIDCredential(
        scopes: [AppleIDAuthorizationScopes.email],
      );

      final oauthCredential = OAuthProvider("appel.com").credential(
        idToken: credential.identityToken,
        accessToken: credential.authorizationCode,
      );

      final useCredential = await _auth.signInWithCredential(oauthCredential);

      final user = useCredential.user;

      return user;
    } catch (e) {}
  }

  Future<void> signOut() async {
    await _auth.signOut();
  }
}
