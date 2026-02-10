import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rin/src/features/auth/domain/user_model.dart';

// 2. Tạo một class State riêng cho màn hình Profile
class ProfileState {
  final UserModel user;
  final Map<String, int> orderStats; // Thêm số liệu đơn hàng vào đây

  ProfileState({required this.user, required this.orderStats});
}

class ProfileController extends StateNotifier<AsyncValue<ProfileState>> {
  ProfileController() : super(const AsyncValue.loading()) {
    _loadProfileData();
  }

  Future<void> _loadProfileData() async {
    // Giả lập delay mạng
    await Future.delayed(const Duration(seconds: 1));

    // A. Lấy User (Dùng Model cũ của bạn)
    final user = const UserModel(
      id: 'user_123',
      name: 'Khánh Nguyễn',
      email: 'khanhnguyen@gmail.com',
      role: 'customer',
      avatar: 'https://i.pravatar.cc/300',
    );

    // B. Lấy thống kê đơn hàng (Dữ liệu này không nằm trong UserModel)
    final stats = {'to_pay': 1, 'to_ship': 3, 'to_receive': 0, 'to_rate': 12};

    // C. Gộp lại trả về UI
    state = AsyncValue.data(ProfileState(user: user, orderStats: stats));
  }
}

final profileControllerProvider =
    StateNotifierProvider<ProfileController, AsyncValue<ProfileState>>((ref) {
      return ProfileController();
    });
