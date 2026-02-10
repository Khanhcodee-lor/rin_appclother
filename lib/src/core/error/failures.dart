// Class cha
abstract class Failure {
  final String message;
  const Failure(this.message);
}

// 1. Lỗi Server (Chung chung)
class ServerFailure extends Failure {
  const ServerFailure([super.message = 'Lỗi máy chủ, vui lòng thử lại sau']);
}

// 2. Lỗi Mạng (Không có mạng)
class NetworkFailure extends Failure {
  const NetworkFailure([super.message = 'Vui lòng kiểm tra kết nối Internet']);
}

// 3. Lỗi Cache (Lỗi bộ nhớ máy)
class CacheFailure extends Failure {
  const CacheFailure([super.message = 'Lỗi truy xuất dữ liệu nội bộ']);
}

// 4. Lỗi Auth (Dùng nhiều nhất cho màn hình Login/Register)
// Message sẽ cụ thể: "Sai mật khẩu", "Email không tồn tại"...
class AuthFailure extends Failure {
  const AuthFailure(super.message);
}