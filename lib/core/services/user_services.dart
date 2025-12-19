import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class UserService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  String? get _userId => _auth.currentUser?.uid;

  // Update User Profile Data in Firestore
  Future<void> updateProfile({
    required String firstName,
    required String lastName,
    required String country,
  }) async {
    try {
      if (_userId == null) throw Exception('Utilisateur non connecté');

      await _firestore.collection('users').doc(_userId).set({
        'firstName': firstName,
        'lastName': lastName,
        'country': country,
        'email': _auth.currentUser?.email, // Keep email in sync
      }, SetOptions(merge: true));

      // Update Display Name in Auth as well
      await _auth.currentUser?.updateDisplayName('$firstName $lastName');
    } catch (e) {
      print("Update Profile Failed: $e");
      throw Exception('Erreur lors de la mise à jour du profil.');
    }
  }

  // Get User Profile Data
  Future<Map<String, dynamic>?> getUserProfile() async {
    try {
      if (_userId == null) return null;

      final doc = await _firestore.collection('users').doc(_userId).get();
      if (doc.exists) {
        return doc.data();
      }
      return null;
    } catch (e) {
      print("Get User Profile Failed: $e");
      return null;
    }
  }
}