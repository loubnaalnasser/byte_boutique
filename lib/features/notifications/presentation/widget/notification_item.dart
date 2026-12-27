import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/utils/app_color.dart';
import '../../../../core/utils/app_font.dart';
import '../../../../core/utils/text_styles.dart';
import '../../data/model/notification_model.dart';

class NotificationItem extends StatelessWidget {
  final NotificationModel item;
  final VoidCallback? onTap;

  const NotificationItem({super.key, required this.item, this.onTap});

  @override
  Widget build(BuildContext context) {
    final bool highlighted = item.isHighlighted;

    final Widget innerCard = ConstrainedBox(
      constraints: BoxConstraints(minHeight: 85.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 87.w,
            height: 85.h,
            child: Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12.r),
                child: Container(
                  width: 70.w,
                  height: 71.h,
                  color: AppColor.white,
                  child: Image.network(
                    item.imageUrl,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) => Image.asset(
                      'assets/images/png/summer_tshirt.png',
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              ),
            ),
          ),

          SizedBox(width: 26.w),

          Expanded(
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Positioned(
                  top: 0,
                  right: 0,
                  child: Text(
                    item.timeAgo,
                    textAlign: TextAlign.right,
                    style: TextStyles.pMedium14.copyWith(
                      color: AppColor.grey600,
                      height: 20 / 14,
                    ),
                  ),
                ),

                Padding(
                  padding: EdgeInsets.only(top: 14.h, right: 4.w),
                  child: _buildContent(),
                ),
              ],
            ),
          ),
        ],
      ),
    );

    if (highlighted) {
      return Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onTap,
          child: Container(
            width: 335.w,
            constraints: BoxConstraints(minHeight: 105.h),
            padding: EdgeInsets.all(10.r),
            decoration: BoxDecoration(
              color: AppColor.white,
              borderRadius: BorderRadius.circular(20.r),
            ),
            child: innerCard,
          ),
        ),
      );
    }

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 30.w),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: innerCard,
      ),
    );
  }

  Widget _buildContent() {
    if (item.type == NotificationType.purchase) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          ConstrainedBox(
            constraints: BoxConstraints(maxWidth: 152.w),
            child: Text(
              item.title, // "Thanks you for purchasing"
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyles.rMedium14.copyWith(
                color: AppColor.black,
                height: 16 / 14,
              ),
            ),
          ),
          SizedBox(height: 6.h),

          if (item.description != null && item.description!.isNotEmpty)
            ConstrainedBox(
              constraints: BoxConstraints(maxWidth: 147.w),
              child: Text(
                item.description!,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyles.style(
                  AppColor.grey600,
                  11,
                  FontWeight.w500,
                  AppFont.poppins,
                  0,
                  15 / 11,
                ),
              ),
            ),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        ConstrainedBox(
          constraints: BoxConstraints(maxWidth: 152.w),
          child: Text(
            item.title, // "We Have New Products With Offers"
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyles.rMedium14.copyWith(
              color: AppColor.grey900, // #2B2B2B
              height: 16 / 14,
            ),
          ),
        ),
        SizedBox(height: 6.h),
        if (item.newPrice != null && item.oldPrice != null)
          Row(
            children: [
              Text(
                '\$${item.newPrice!.toStringAsFixed(2)}',
                style: TextStyles.pMedium14.copyWith(
                  color: AppColor.grey900, // #2B2B2B
                  height: 20 / 14,
                ),
              ),
              SizedBox(width: 20.w),
              Text(
                '\$${item.oldPrice!.toStringAsFixed(2)}',
                style: TextStyles.pMedium14.copyWith(
                  color: AppColor.grey600, // #707B81
                  height: 20 / 14,
                ),
              ),
            ],
          ),
      ],
    );
  }
}
