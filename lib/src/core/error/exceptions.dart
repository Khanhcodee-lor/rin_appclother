// Gọi khi Server trả về lỗi (VD: 404, 500)
class ServerException implements Exception {}

// Gọi khi không có Internet
class NetworkException implements Exception {}

// Gọi khi lỗi lưu/đọc dữ liệu dưới máy (Cache)
class CacheException implements Exception {}

// Gọi khi lỗi liên quan đến xác thực (Auth)
// Có thêm message để truyền thông báo từ Firebase về (VD: "Email đã tồn tại")
class AuthException implements Exception {
  final String message;
  AuthException(this.message);
}