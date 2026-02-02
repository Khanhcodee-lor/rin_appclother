import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:rin/src/core/constants/app_build_texts.dart';
import 'package:rin/src/core/constants/app_colors.dart';
import 'package:rin/src/features/cart/presentation/cart_controller.dart';
import 'package:rin/src/features/cart/presentation/cart_item_widget.dart';
import 'package:rin/src/features/cart/presentation/mock_cart_controller.dart';
import 'package:rin/src/shared/custom_back_button.dart';

class CartScreen extends ConsumerWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cartItems = ref.watch(cartControllerProvider);
    final selectedItems = cartItems.where((item) => item.isSelected).toList();
    final double totalPrice = selectedItems.fold(
      0,
      (sum, item) => sum + (item.product.price * item.quantity),
    );
    return Scaffold(
      appBar: AppBar(
        leadingWidth: 60.w,

        leading: CustomBackButton(),
        title: "My Cart".h1Custom(size: 22.sp),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(
              FontAwesomeIcons.solidMessage,
              color: AppColors.accentColor,
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: cartItems.isEmpty
                ? const Center(child: Text("Giỏ hàng trống"))
                : ListView.builder(
                    padding: EdgeInsets.symmetric(
                      horizontal: 24.w,
                      vertical: 10.h,
                    ),
                    itemCount: cartItems.length,
                    itemBuilder: (context, index) {
                      final item = cartItems[index];
                      return CartItemWidget(
                        item: item,
                        onIncrease: () {
                          ref
                              .read(mockCartProvider.notifier)
                              .addQuantity(item.id, 1);
                        },
                        onDecrease: () {
                          ref
                              .read(mockCartProvider.notifier)
                              .addQuantity(item.id, -1);
                        },
                        onSelect: () {
                          ref
                              .read(mockCartProvider.notifier)
                              .toggleSelection(item.id);
                        },
                        onDelete: () {
                          ref
                              .read(mockCartProvider.notifier)
                              .removeItem(item.id);
                        },
                      );
                    },
                  ),
          ),

          Container(
            padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 20.h),
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(30.r),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 20,
                  offset: const Offset(2, -5),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    "Total (${selectedItems.length} items):".labelCustom(
                      size: 14.sp,
                      color: AppColors.textColor,
                      fontWeight: FontWeight.bold,
                    ),
                    NumberFormat.currency(locale: 'vi_VN', symbol: '₫')
                        .format(totalPrice)
                        .labelCustom(
                          size: 14.sp,
                          color: AppColors.accentColor,
                          fontWeight: FontWeight.bold,
                        ),
                  ],
                ),
                SizedBox(height: 15.h),
                SizedBox(
                  width: double.infinity,
                  height: 52.h,
                  child: ElevatedButton(
                    onPressed: selectedItems.isEmpty
                        ? null
                        : () {
                            context.push('/payment', extra: totalPrice);
                          },
                    style: ElevatedButton.styleFrom(
                      elevation: 0,
                      backgroundColor: Colors.transparent,
                      disabledBackgroundColor: Colors.transparent,
                      shadowColor: Colors.transparent,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14.r),
                      ),
                      padding: EdgeInsets.zero,
                    ),
                    child: Ink(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14.r),
                        gradient: selectedItems.isEmpty
                            ? LinearGradient(
                                colors: [
                                  Colors.grey.shade400,
                                  Colors.grey.shade500,
                                ],
                              )
                            : const LinearGradient(
                                colors: [
                                  AppColors.accentColor,
                                  Color(0xFF6C63FF),
                                ],
                                begin: Alignment.centerLeft,
                                end: Alignment.centerRight,
                              ),
                        boxShadow: selectedItems.isEmpty
                            ? []
                            : [
                                BoxShadow(
                                  color: AppColors.accentColor.withOpacity(
                                    0.35,
                                  ),
                                  blurRadius: 12,
                                  offset: const Offset(0, 6),
                                ),
                              ],
                      ),
                      child: Center(
                        child: "BUY NOW".h1Custom(
                          size: 14.sp,
                          color: AppColors.background,
                          fontweight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
