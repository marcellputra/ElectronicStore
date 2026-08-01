import 'package:google_sign_in/google_sign_in.dart';

class GoogleAuthService {
  final GoogleSignIn _googleSignIn = GoogleSignIn();

  Future<GoogleSignInAccount?> signIn() async {
    try {
      // Putuskan koneksi akun sebelumnya agar muncul pemilih akun
      await _googleSignIn.disconnect();
    } catch (_) {
      // Abaikan jika belum pernah login sebelumnya
    }

    return await _googleSignIn.signIn();
  }

  Future<void> signOut() async {
    await _googleSignIn.signOut();
  }
}