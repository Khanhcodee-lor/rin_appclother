import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rin/src/core/constants/app_build_texts.dart';
import 'package:rin/src/core/constants/app_colors.dart';

class HomeSearchBar extends StatelessWidget {
  const HomeSearchBar({super.key});
  // Hàm tính toán lời chào dựa trên giờ hiện tại
  String _getGreeting() {
    final hour = DateTime.now().hour;
    if (hour >= 5 && hour < 12) {
      return "Good Morning";
    } else if (hour >= 12 && hour < 18) {
      return "Good Afternoon";
    } else {
      return "Good Evening";
    }
  }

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
        String userName = "Khach hang";
        //String avatarUrl = "";

        if (snapshot.hasData && snapshot.data!.exists) {
          final data = snapshot.data!.data() as Map<String, dynamic>;
          userName =
              data['name'] ??
              user.email ??
              "Khách hàng"; // Ưu tiên lấy tên, nếu k có thì lấy email
          //avatarUrl = data['avatarUrl'] ?? "";
        }

        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      "${_getGreeting()}. ".labelCustom(size: 12),
                      userName.labelCustom(
                        size: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ],
                  ),

                  "Welcome to RIN".h1Custom(
                    size: 24,
                    color: AppColors.accentColor,
                  ),
                ],
              ),
            ),

            Container(
              height: 60,
              width: 60,
              decoration: const BoxDecoration(
                color: AppColors.extraColor,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30),
                  bottomLeft: Radius.circular(30),
                  topRight: Radius.zero,
                  bottomRight: Radius.zero,
                ),
              ),
              child: const Icon(Icons.search, size: 30),
            ),
          ],
        );
      },
    );
  }
}
