import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Keep track of Auth state changes
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  // Get current user
  User? get currentUser => _auth.currentUser;

  // Check if emails exists
  Future<bool> checkEmailExists(String email) async {
    try {
      final methods = await _auth.fetchSignInMethodsForEmail(email);
      return methods.isNotEmpty;
    } catch (e) {
      print("Check Email Exists Failed: $e");
      return false;
    }
  }

  // Sign up with Email and Password
  Future<UserCredential> signUpWithCredentials({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
  }) async {
    try {
      // Créer l'utilisateur
      UserCredential result = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      // Mettre à jour le profil avec le nom
      await result.user?.updateDisplayName('$firstName $lastName');
      
      // Envoyer l'email de vérification (optionnel)
      await result.user?.sendEmailVerification();

      return result;
    } on FirebaseAuthException catch (e) {
      throw Exception(_handleAuthException(e));
    } catch (e) {
      print("Sign Up Failed: $e");
      throw Exception('Une erreur est survenue lors de l\'inscription.');
    }
  }

  // Send Reset Password Email
  Future<void> sendPasswordResetEmail(String email) async {
    bool emailExists = await checkEmailExists(email);

    if (!emailExists) {
      throw Exception('Cet email n\'existe pas.');
    }

    try {
      await _auth.sendPasswordResetEmail(email: email);
    } on FirebaseAuthException catch (e) {
      throw Exception(_handleAuthException(e));
    }
  }

  // Update user password
  Future<void> changePassword(String currentPassword, String newPassword) async {
    try {
      final user = _auth.currentUser;
      if (user == null) {
        throw Exception('Aucun utilisateur connecté');
      }

      // Re-authenticate first
      final credential = EmailAuthProvider.credential(
        email: user.email!,
        password: currentPassword,
      );

      await user.reauthenticateWithCredential(credential);
      
      // Then update password
      await user.updatePassword(newPassword);
    } on FirebaseAuthException catch (e) {
      throw Exception(_handleAuthException(e));
    }
  }

  // Sign in with Email and Password
  Future<UserCredential> signInWithCredentials(String email, String password) async {
    try {
      // Signs in an existing user with email and password.
      UserCredential result = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return result;
    } on FirebaseAuthException catch (e) {
      throw Exception(_handleAuthException(e));
    } catch (e) {
      print("Sign In Failed: $e");
      throw Exception('Une erreur est survenue lors de la connexion.');
    }
  }

  // Sign Out
  Future<void> signOut() async {
    try {
      await _auth.signOut();
    } catch (e) {
      print("Sign Out Failed: $e");
      throw e;
    }
  }

  // Handle Auth Exception
  String _handleAuthException(FirebaseAuthException e) {
    switch (e.code) {
      case 'user-not-found':
        return 'Email ou mot de passe incorrect.';
      case 'invalid-email':
        return 'Email ou mot de passe incorrect.';
      case 'wrong-password':
        return 'Email ou mot de passe incorrect.';
      case 'weak-password':
        return 'Le mot de passe est trop faible.';
      case 'email-already-in-use':
        return 'Cet email est déjà utilisé.';
      case 'too-many-requests':
        return 'Trop de tentatives. Veuillez réessayer plus tard.';
      case 'requires-recent-login':
        return 'Veuillez vous reconnecter pour effectuer cette action.';
      case 'operation-not-allowed':
        return 'Cette opération n\'est pas autorisée.';
      case 'invalid-credential':
        return 'Email ou mot de passe incorrect.';
      default:
        return 'Une erreur est survenue: veuiller reesayer.';
    }
  }
}