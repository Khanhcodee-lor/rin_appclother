import 'dart:async'; // Thêm thư viện Timer
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:rin/src/features/products/domain/product_model.dart';

class HomeBanner extends StatefulWidget {
  final List<ProductModel> products;

  const HomeBanner({super.key, required this.products});

  @override
  State<HomeBanner> createState() => _HomeBannerState();
}

class _HomeBannerState extends State<HomeBanner> {
  // PageController để quản lý việc lướt
  final PageController _pageController = PageController();
  int _currentIndex = 0;
  Timer? _timer; // Biến để giữ bộ đếm thời gian

  @override
  void initState() {
    super.initState();
    // Kích hoạt tính năng tự động lướt khi widget được tạo
    _startAutoSlide();
  }

  @override
  void dispose() {
    // Hủy bộ đếm khi widget bị tắt để tránh rò rỉ bộ nhớ
    _timer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  // Hàm bắt đầu tự động lướt
  void _startAutoSlide() {
    // Cứ 3 giây thì chạy hàm bên trong 1 lần
    _timer = Timer.periodic(const Duration(seconds: 3), (Timer timer) {
      if (_currentIndex < widget.products.length - 1) {
        // Nếu chưa đến trang cuối, thì tăng index lên 1
        _currentIndex++;
      } else {
        // Nếu đã đến trang cuối, thì quay về trang đầu (index 0)
        _currentIndex = 0;
      }

      // Bảo PageController lướt đến trang mới
      if (_pageController.hasClients) {
        _pageController.animateToPage(
          _currentIndex,
          duration: const Duration(
            milliseconds: 500,
          ), // Thời gian lướt (0.5 giây)
          curve: Curves.easeInOut, // Hiệu ứng lướt mượt mà
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // 1. Khu vực hiển thị Banner (PageView)
        SizedBox(
          height: 380.h,
          width: double.infinity,
          // Dùng GestureDetector để khi người dùng chạm vào thì dừng tự động lướt
          child: GestureDetector(
            onPanDown: (_) => _timer?.cancel(), // Chạm vào thì dừng
            onPanCancel: () => _startAutoSlide(), // Bỏ tay ra thì chạy lại
            onPanEnd: (_) => _startAutoSlide(), // Bỏ tay ra thì chạy lại
            child: PageView.builder(
              controller: _pageController,
              itemCount: widget.products.length,
              onPageChanged: (index) {
                setState(() {
                  _currentIndex = index;
                });
              },
              itemBuilder: (context, index) {
                final product = widget.products[index];
                return _buildBannerItem(product);
              },
            ),
          ),
        ),

        const SizedBox(height: 10),

        // 2. Dấu chấm chỉ dẫn (Indicator)
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            widget.products.length,
            (index) => AnimatedContainer(
              // Dùng AnimatedContainer cho mượt
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.symmetric(horizontal: 4),
              width: _currentIndex == index ? 20 : 8,
              height: 8,
              decoration: BoxDecoration(
                color: _currentIndex == index ? Colors.black : Colors.grey[300],
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
        ),
      ],
    );
  }

  // Widget thiết kế từng cái thẻ Banner (Giữ nguyên như cũ)
  // Thay thế hàm _buildBannerItem cũ bằng hàm này
  Widget _buildBannerItem(ProductModel product) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        // Xóa màu nền cứng đi, để ảnh làm nền chủ đạo
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Stack(
          fit: StackFit.expand, // Quan trọng: Để các lớp bung full khung
          children: [
            // --- LỚP 1: ẢNH NỀN FULL (Tràn viền) ---
            Image.network(
              product.imageUrl,
              fit: BoxFit.cover, // Ảnh phủ kín khung hình
              errorBuilder: (_, __, ___) =>
                  const Center(child: Icon(Icons.image)),
            ),

            // --- LỚP 2: GRADIENT MASK (Vị cứu tinh) ---
            // Phủ một lớp màu trắng mờ từ trên xuống để làm nền cho chữ
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.white.withOpacity(
                      0.95,
                    ), // Trên cùng trắng đục (để hiện chữ đen)
                    Colors.white.withOpacity(0.7), // Giữa mờ dần
                    Colors.transparent, // Dưới cùng trong suốt (để hiện ảnh)
                  ],
                  stops: const [0.0, 0.4, 1.0], // Chỉ phủ trắng 40% phía trên
                ),
              ),
            ),

            // --- LỚP 3: NỘI DUNG CHỮ (Giờ đã an toàn trên nền trắng) ---
            Positioned(
              left: 20.w,
              top: 30.h,
              right: 20.w, // Thêm right để giới hạn chiều ngang
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 8.w,
                      vertical: 4.h,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      "NEW COLLECTION",
                      style: TextStyle(
                        fontSize: 10.sp,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    product.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 24.sp,
                      fontWeight: FontWeight.w900,
                      color: Colors
                          .black, // Chữ đen giờ đã nổi bần bật trên nền trắng mờ
                      height: 1.1,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    NumberFormat.currency(
                      locale: 'vi_VN',
                      symbol: 'đ',
                    ).format(product.price),
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey[800],
                    ),
                  ),
                ],
              ),
            ),

            // --- LỚP 4: NÚT BẤM (Thiết kế lại cho gọn) ---
            Positioned(
              bottom: 20.h,
              left: 0,
              right: 0,
              child: Center(
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 24.w,
                    vertical: 12.h,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.9), // Nút trắng hơi mờ
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 10,
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min, // Nút co lại vừa nội dung
                    children: [
                      Text(
                        "Mua Ngay",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14.sp,
                        ),
                      ),
                      SizedBox(width: 5.w),
                      const Icon(Icons.arrow_forward, size: 16),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
