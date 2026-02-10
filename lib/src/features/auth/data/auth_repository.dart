import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rin/src/features/auth/domain/user_model.dart';

// Provider cung cấp AuthRepository cho toàn bộ ứng dụng
final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepository(FirebaseAuth.instance, FirebaseFirestore.instance);
});

// Stream cung cấp trạng thái đăng nhập (User thay đổi thì Stream này báo về)
final authStateChangesProvider = StreamProvider<User?>((ref) {
  return ref.watch(authRepositoryProvider).authStateChanges;
});

class AuthRepository {
  final FirebaseAuth _firebaseAuth;
  final FirebaseFirestore _firestore;

  AuthRepository(this._firebaseAuth, this._firestore);

  // 1. Stream lắng nghe trạng thái đăng nhập (Có User hay null)
  Stream<User?> get authStateChanges => _firebaseAuth.authStateChanges();

  // 2. Lấy User hiện tại (Firebase User)
  User? get currentUser => _firebaseAuth.currentUser;

  // 3. ĐĂNG KÝ (Register)
  Future<void> register({
    required String email,
    required String password,
    required String name,
    required String phone,
  }) async {
    try {
      // A. Tạo tài khoản bên Authentication
      final userCredential = await _firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      if (userCredential.user == null) {
        throw Exception("Đăng ký thất bại: Không tạo được User ID.");
      }

      // B. Tạo User Model để lưu xuống Firestore
      final newUser = UserModel(
        id: userCredential.user!.uid,
        email: email,
        name: name,
        phone: phone,
        role: 'customer', // Mặc định là khách hàng
        avatarUrl: '',
      );

      // C. Lưu thông tin chi tiết vào Firestore
      await _firestore
          .collection('users')
          .doc(newUser.id)
          .set(newUser.toJson());
    } on FirebaseAuthException catch (e) {
      // Xử lý lỗi từ Firebase (Email trùng, mật khẩu yếu...)
      throw _handleFirebaseAuthError(e);
    } catch (e) {
      throw Exception("Lỗi không xác định: $e");
    }
  }

  // 4. ĐĂNG NHẬP (Login)
  Future<UserModel> login(String email, String password) async {
    try {
      // A. Xác thực email/password
      final userCredential = await _firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      if (userCredential.user == null) {
        throw Exception("Đăng nhập thất bại.");
      }

      // B. Lấy thông tin chi tiết từ Firestore
      final doc = await _firestore
          .collection('users')
          .doc(userCredential.user!.uid)
          .get();

      if (!doc.exists) {
        throw Exception("Tài khoản không tồn tại trong hệ thống dữ liệu.");
      }

      // C. Trả về UserModel hoàn chỉnh
      return UserModel.fromJson(doc.data()!);
    } on FirebaseAuthException catch (e) {
      throw _handleFirebaseAuthError(e);
    } catch (e) {
      throw Exception("Lỗi đăng nhập: $e");
    }
  }

  // 5. ĐĂNG XUẤT (Sign Out)
  Future<void> signOut() async {
    await _firebaseAuth.signOut();
  }

  // 6. LẤY USER ROLE (Để phân quyền Admin/Customer)
  Future<String> getUserRole(String uid) async {
    try {
      final doc = await _firestore.collection('users').doc(uid).get();
      if (doc.exists && doc.data() != null) {
        return doc.data()!['role'] ?? 'customer';
      }
      return 'customer';
    } catch (e) {
      return 'customer'; // Mặc định nếu lỗi thì coi là khách
    }
  }

  // 7. HÀM PHỤ: Xử lý thông báo lỗi tiếng Việt cho thân thiện
  String _handleFirebaseAuthError(FirebaseAuthException e) {
    switch (e.code) {
      case 'user-not-found':
        return 'Không tìm thấy tài khoản với email này.';
      case 'wrong-password':
        return 'Mật khẩu không chính xác.';
      case 'email-already-in-use':
        return 'Email này đã được đăng ký rồi.';
      case 'invalid-email':
        return 'Địa chỉ email không hợp lệ.';
      case 'weak-password':
        return 'Mật khẩu quá yếu (cần ít nhất 6 ký tự).';
      case 'too-many-requests':
        return 'Bạn đã thử quá nhiều lần. Vui lòng thử lại sau.';
      default:
        return 'Lỗi xác thực: ${e.message}';
    }
  }
}
