import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthController extends GetxController {
  static AuthController get instance => Get.find<AuthController>();

  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;

  final FirebaseAuth _auth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();

  /// Sign in with Google
Future<User?> signInWithGoogle() async {
  try {
    isLoading.value = true;
    errorMessage.value = '';

    print("DEBUG: Starting Google Sign-In");

    // 1. Pick account
    final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
    if (googleUser == null) {
      print("DEBUG: Google Sign-In cancelled by user");
      isLoading.value = false;
      errorMessage.value = "Sign-in cancelled by user";
      return null;
    }

    print("DEBUG: Google user selected: ${googleUser.email}");

    // 2. Authentication tokens
    final GoogleSignInAuthentication googleAuth =
        await googleUser.authentication;

    print("DEBUG: Got Google tokens. ID Token: ${googleAuth.idToken != null}");

    // 3. Firebase credential
    final credential = GoogleAuthProvider.credential(
      accessToken: googleAuth.accessToken,
      idToken: googleAuth.idToken,
    );

    print("DEBUG: Firebase credential created");

    // 4. Firebase login
    final userCredential =
        await _auth.signInWithCredential(credential);

    print("DEBUG: Firebase Sign-In success");
    print("DEBUG: User Email: ${userCredential.user?.email}");
    print("DEBUG: User Name: ${userCredential.user?.displayName}");

    isLoading.value = false;
    return userCredential.user;

  } catch (e) {
    print("ERROR: Google Sign-In failed → $e");

    errorMessage.value = e.toString();
    isLoading.value = false;
    return null;
  }
}


  /// Sign out
  Future<void> signOut() async {
    await _googleSignIn.signOut();
    await _auth.signOut();
  }

  /// Getters
  String? getUserDisplayName() => _auth.currentUser?.displayName;
  String? getUserEmail() => _auth.currentUser?.email;
  String? getUserPhoto() => _auth.currentUser?.photoURL;
  bool isLoggedIn() => _auth.currentUser != null;
}
