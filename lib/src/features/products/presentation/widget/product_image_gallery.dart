import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rin/src/core/constants/app_colors.dart';

class ProductImageGallery extends StatefulWidget {
  final String initialImage;
  final List<String> allImages;

  const ProductImageGallery({
    super.key,
    required this.initialImage,
    required this.allImages,
  });

  @override
  State<ProductImageGallery> createState() => _ProductImageGalleryState();
}

class _ProductImageGalleryState extends State<ProductImageGallery> {
  late String _currentImageUrl;

  @override
  void initState() {
    super.initState();
    _currentImageUrl = widget.initialImage;
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // 1. ẢNH TO (NỀN)
        SizedBox(
          height: 0.5.sh,
          width: double.infinity,
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            child: Image.network(
              _currentImageUrl,
              key: ValueKey(_currentImageUrl),
              fit: BoxFit.cover,
              width: double.infinity,
              height: double.infinity,
              errorBuilder: (_, __, ___) => Container(
                color: Colors.grey[200],
                child: const Center(
                  child: Icon(Icons.broken_image, color: Colors.grey),
                ),
              ),
            ),
          ),
        ),

        // 2. LIST ẢNH NHỎ (THUMBNAILS)
        if (widget.allImages.length > 1)
          Positioned(
            top: 0.38.sh,
            right: 20.w,
            child: Row(
              children: List.generate(widget.allImages.length, (index) {
                final imgUrl = widget.allImages[index];
                final isSelected = _currentImageUrl == imgUrl;
                return GestureDetector(
                  onTap: () => setState(() => _currentImageUrl = imgUrl),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    margin: EdgeInsets.only(bottom: 10.h),
                    width: 50.w,
                    height: 50.w,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      border: isSelected
                          ? Border.all(color: AppColors.accentColor, width: 2)
                          : Border.all(color: Colors.white, width: 2),
                      image: DecorationImage(
                        image: NetworkImage(imgUrl),
                        fit: BoxFit.cover,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black26,
                          blurRadius: 4,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                  ),
                );
              }),
            ),
          ),
      ],
    );
  }
}
