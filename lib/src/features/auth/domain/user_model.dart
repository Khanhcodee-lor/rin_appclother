import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_model.freezed.dart';
part 'user_model.g.dart';

@freezed
class UserModel with _$UserModel {
  const factory UserModel({
    required String id,
    required String name,
    required String email,
    //Nếu dữ liệu đầu vào (ví dụ từ API) không có trường role, nó sẽ tự
    // động gán giá trị là 'customer'.
    @Default('customer') String role, //admin or customer
    String? avatar,

    @Default('') String phone,
    @Default('') String avatarUrl,
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);
}
