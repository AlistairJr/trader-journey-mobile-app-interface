import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:trader_jorney/features/models/mt5_account_model.dart';

class AccountService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Collection reference
  CollectionReference get _usersCollection => _firestore.collection('users');

  // Get current user ID
  String? get _userId => _auth.currentUser?.uid;

  // Add MT5 Account
  Future<void> addAccount(MT5AccountModel account) async {
    try {
      if (_userId == null) throw Exception('Utilisateur non connecté');

      // Use mt5ID as the document ID
      await _usersCollection
          .doc(_userId)
          .collection('mt5Accounts')
          .doc(account.mt5ID) // Use mt5ID as the document ID
          .set(account.toMap());
    } catch (e) {
      print("Add Account Failed: $e");
      throw Exception('Erreur lors de l\'ajout du compte MT5.');
    }
  }

  // Get all MT5 Accounts
  Stream<List<MT5AccountModel>> getAccounts() {
    if (_userId == null) return Stream.value([]);

    return _usersCollection
        .doc(_userId)
        .collection('mt5Accounts')
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        return MT5AccountModel.fromMap(doc.data() as Map<String, dynamic>, doc.id);
      }).toList();
    });
  }

  // Update MT5 Account
  Future<void> updateAccount(MT5AccountModel account) async {
    try {
      if (_userId == null) throw Exception('Utilisateur non connecté');

      await _usersCollection
          .doc(_userId)
          .collection('mt5Accounts')
          .doc(account.id)
          .update(account.toMap());
    } catch (e) {
      print("Update Account Failed: $e");
      throw Exception('Erreur lors de la mise à jour du compte.');
    }
  }

  // Delete MT5 Account
  Future<void> deleteAccount(String accountId) async {
    try {
      if (_userId == null) throw Exception('Utilisateur non connecté');

      await _usersCollection
          .doc(_userId)
          .collection('mt5Accounts')
          .doc(accountId)
          .delete();
    } catch (e) {
      print("Delete Account Failed: $e");
      throw Exception('Erreur lors de la suppression du compte.');
    }
  }

  // Set Principal Account
  Future<void> setPrincipalAccount(String accountId) async {
     try {
      if (_userId == null) throw Exception('Utilisateur non connecté');
      
      final batch = _firestore.batch();
      final accountsRef = _usersCollection.doc(_userId).collection('accounts');
      
      // Get all accounts
      final querySnapshot = await accountsRef.get();

      for (var doc in querySnapshot.docs) {
        if (doc.id == accountId) {
           batch.update(doc.reference, {'isPrincipal': true});
        } else {
           // If this account was principal, set it to false. 
           // Optimisation: check if isPrincipal is true before updating
           if (doc.data()['isPrincipal'] == true) {
             batch.update(doc.reference, {'isPrincipal': false});
           }
        }
      }

      await batch.commit();
    } catch (e) {
      print("Set Principal Account Failed: $e");
      throw Exception('Erreur lors de la définition du compte principal.');
    }
  }
}