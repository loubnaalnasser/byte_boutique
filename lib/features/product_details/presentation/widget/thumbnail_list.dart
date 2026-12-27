import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/utils/app_color.dart';
import 'product_image.dart';

class ThumbnailList extends StatelessWidget {
  final List<String> images;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  const ThumbnailList({
    super.key,
    required this.images,
    required this.selectedIndex,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 56.r,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        itemCount: images.length,
        separatorBuilder: (_, __) => SizedBox(width: 14.w),
        itemBuilder: (_, index) => GestureDetector(
          onTap: () => onSelected(index),
          child: Container(
            width: 56.r,
            padding: EdgeInsets.all(6.r),
            decoration: BoxDecoration(
              color: AppColor.white,
              borderRadius: BorderRadius.circular(16.r),
              border: Border.all(
                color: index == selectedIndex
                    ? AppColor.primary
                    : AppColor.white,
              ),
            ),
            child: ProductImage(url: images[index]),
          ),
        ),
      ),
    );
  }
}
