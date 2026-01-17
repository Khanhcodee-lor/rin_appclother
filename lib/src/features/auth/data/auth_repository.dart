import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rin/src/features/auth/domain/user_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

// Cung cấp AuthRepository cho toàn bộ app
final authRepositoryProvider = Provider(
  (ref) => AuthRepository(FirebaseAuth.instance, FirebaseFirestore.instance),
);

class AuthRepository {
  final FirebaseAuth _firebaseAuth;
  final FirebaseFirestore _firebaseFirestore;

  AuthRepository(this._firebaseAuth, this._firebaseFirestore);

  // Lay user hien tai
  Stream<User?> get authStateChanges => _firebaseAuth
      .authStateChanges(); // Stream báo có user app tự nhảy về trang home

  // Dang nhap
  Future<UserModel> login(String email, String password) async {
    //credential thong tin xac thuc
    final credential = await _firebaseAuth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    if (credential.user == null) {
      throw Exception('User not found');
    }

    final doc = await _firebaseFirestore
        .collection('users')
        .doc(credential.user!.uid)
        .get();

    return UserModel.fromJson(doc.data()!);
  }

  //Dang xuat
  Future<void> signOut() async {
    await _firebaseAuth.signOut();
  }

  //Lay ham role de dieu huong
  Future<String> getUserRole(String uid) async {
    final doc = await _firebaseFirestore.collection('users').doc(uid).get();
    return doc.data()?['role'] ?? 'customer';
  }
}
