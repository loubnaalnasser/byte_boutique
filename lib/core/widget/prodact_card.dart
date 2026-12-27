import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:project1/core/utils/app_color.dart';
import 'custom_like.dart';

class ProductCard extends StatelessWidget {
  final String imageUrl;
  final String title;
  final String price;
  final bool isLiked;
  final VoidCallback onLikeTap;
  final bool showAddButton;
  final VoidCallback? onAddTap;
  final List<Color>? options;

  const ProductCard({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.price,
    required this.isLiked,
    required this.onLikeTap,
    this.showAddButton = false,
    this.onAddTap,
    this.options,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColor.white,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: AppColor.grey50,
            blurRadius: 8.r,
            offset: Offset(0, 4.h),
          ),
        ],
      ),
      padding: EdgeInsets.all(12.r),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // صورة المنتج
          Expanded(
            child: Center(
              child: Image.network(
                imageUrl,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Icon(
                  Icons.image_not_supported,
                  size: 50.r,
                  color: AppColor.grey200,
                ),
              ),
            ),
          ),
          SizedBox(height: 8.h),
          // العنوان وزر اللايك
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColor.blueGrey900,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              CustomLike(
                isLiked: isLiked,
                onTap: onLikeTap,
                size: 20,
              ),
            ],
          ),
          SizedBox(height: 4.h),
          // خيارات الألوان (إن وجدت في المفضلة)
          if (options != null && options!.isNotEmpty) ...[
            Row(
              children: options!.map((color) {
                return Container(
                  width: 14.r,
                  height: 14.r,
                  margin: EdgeInsets.only(right: 6.w),
                  decoration: BoxDecoration(
                    color: color,
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColor.grey100, width: 1.w),
                  ),
                );
              }).toList(),
            ),
            SizedBox(height: 6.h),
          ],
          // السعر وزر الإضافة (إن وجد في الهوم)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                price,
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.bold,
                  color: AppColor.blueGrey900,
                ),
              ),
              if (showAddButton)
                GestureDetector(
                  onTap: onAddTap,
                  child: Container(
                    width: 32.r,
                    height: 32.r,
                    decoration: BoxDecoration(
                      color: AppColor.primary,
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    child: Icon(
                      Icons.add,
                      color: AppColor.white,
                      size: 18.r,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}