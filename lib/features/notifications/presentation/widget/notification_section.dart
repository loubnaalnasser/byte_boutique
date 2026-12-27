import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/utils/app_color.dart';
import '../../../../core/utils/text_styles.dart';
import '../../data/model/notification_model.dart';
import 'notification_item.dart';

class NotificationSection extends StatelessWidget {
  final String title;
  final List<NotificationModel> items;
  final double gapAfterTitle;
  final String? titleColorType;
  final ValueChanged<NotificationModel>? onItemTap;

  const NotificationSection({
    super.key,
    required this.title,
    required this.items,
    this.gapAfterTitle = 16,
    this.titleColorType,
    this.onItemTap,
  });

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) return const SizedBox.shrink();

    final Color titleColor = title == 'Yesterday'
        ? AppColor.blueGrey900
        : AppColor.grey900;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(left: 20.w),
          child: Text(
            title,
            style: TextStyles.rSemiBold18.copyWith(
              color: titleColor,
              height: 22 / 18,
            ),
          ),
        ),
        SizedBox(height: gapAfterTitle.h),
        for (var i = 0; i < items.length; i++) ...[
          NotificationItem(
            item: items[i],
            onTap: () => onItemTap?.call(items[i]),
          ),
          if (i != items.length - 1) SizedBox(height: 16.h),
        ],
      ],
    );
  }
}
