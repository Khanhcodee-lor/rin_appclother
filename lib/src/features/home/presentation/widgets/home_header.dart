import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:rin/src/core/constants/app_colors.dart';
import 'package:rin/src/core/constants/app_sizes.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      return Container(
        padding: EdgeInsets.symmetric(vertical: 10.h),
        child: Row(
          children: [
            const CircleAvatar(child: Icon(Icons.person)),
            SizedBox(width: 10.w),
            const Text(
              "Vui lòng đăng nhập",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
      );
    }

    // Lắng nghe dữ liệu từ Realtime từ firestore
    return StreamBuilder<DocumentSnapshot>(
      stream: FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .snapshots(),
      builder: (context, snapshot) {
        //String userName = "Khach hang";
        String avatarUrl = "";

        if (snapshot.hasData && snapshot.data!.exists) {
          final data = snapshot.data!.data() as Map<String, dynamic>;
          //userName =
          data['name'] ??
              user.email ??
              "Khách hàng"; // Ưu tiên lấy tên, nếu k có thì lấy email
          avatarUrl = data['avatarUrl'] ?? "";
        }

        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Container(
                  padding: EdgeInsets.all(10.w),
                  decoration: BoxDecoration(
                    color: AppColors.extraColor,
                    borderRadius: BorderRadius.circular(AppSizes.radiusXL),
                  ),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 26,
                        backgroundColor: AppColors.greyborder,
                        child: CircleAvatar(
                          radius: 24,
                          backgroundImage: avatarUrl.isNotEmpty
                              ? NetworkImage(avatarUrl)
                              : null,
                          child: avatarUrl.isEmpty ? Icon(Icons.person) : null,
                        ),
                      ),
                      SizedBox(width: 12.w),
                      IconButton(
                        onPressed: () {
                          context.push("/cart_push");
                        },
                        icon: Icon(
                          FontAwesomeIcons.bagShopping,
                          color: AppColors.accentColor,
                        ),
                        padding: EdgeInsets.all(14.w),
                        style: IconButton.styleFrom(
                          backgroundColor: AppColors.background,
                          shape: CircleBorder(
                            side: const BorderSide(
                              color: AppColors.greyborder, // Màu viền
                              width: 1.5, // Độ dày viền
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            Container(
              padding: EdgeInsets.all(10.w),
              decoration: BoxDecoration(
                color: AppColors.extraColor,
                borderRadius: BorderRadius.circular(AppSizes.radiusFull),
              ),
              child: Stack(
                children: [
                  Container(
                    padding: EdgeInsets.all(12.w),
                    decoration: BoxDecoration(
                      color: AppColors.background,
                      shape: BoxShape.circle,
                      // border: Border.all(
                      //   color: AppColors.greyborder, // Màu viền xám
                      //   width: 1.5, // Độ dày của viền
                      // ),
                    ),
                    child: const Icon(
                      FontAwesomeIcons.solidMessage,
                      color: AppColors.accentColor,
                    ),
                  ),
                  Positioned(
                    right: 8,
                    top: 8,
                    child: Container(
                      width: 8.w,
                      height: 8.w,
                      decoration: const BoxDecoration(
                        color: Colors.blue,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
