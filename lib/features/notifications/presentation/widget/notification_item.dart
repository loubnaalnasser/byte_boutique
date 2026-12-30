import 'package:flutter/material.dart';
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

    final Widget innerCard = Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: 72,
          height: 72,
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: highlighted ? AppColor.grey50 : AppColor.white,
            borderRadius: BorderRadius.circular(16),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              item.imageUrl,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) => Transform.rotate(
                angle: -0.26,
                child: Image.asset(
                  'assets/images/png/summer_tshirt.png',
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(
                      item.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyles.rMedium14.copyWith(
                        color: highlighted ? AppColor.black : AppColor.grey900,
                        height: 18 / 14,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    item.timeAgo,
                    textAlign: TextAlign.right,
                    style: TextStyles.pMedium14.copyWith(
                      color: AppColor.grey600,
                      height: 20 / 14,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              _buildBottomDetails(),
            ],
          ),
        ),
      ],
    );

    if (highlighted) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onTap,
          child: Container(
            constraints: const BoxConstraints(minHeight: 96),
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColor.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: innerCard,
          ),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: innerCard,
      ),
    );
  }

  Widget _buildBottomDetails() {
    if (item.type == NotificationType.purchase) {
      if (item.description == null || item.description!.isEmpty) {
        return const SizedBox.shrink();
      }
      return Text(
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
      );
    }
    if (item.newPrice != null && item.oldPrice != null) {
      return Wrap(
        spacing: 20,
        runSpacing: 4,
        children: [
          Text(
            '\$${item.newPrice!.toStringAsFixed(2)}',
            style: TextStyles.pMedium14.copyWith(
              color: AppColor.grey900,
              height: 20 / 14,
            ),
          ),
          Text(
            '\$${item.oldPrice!.toStringAsFixed(2)}',
            style: TextStyles.pMedium14.copyWith(
              color: AppColor.grey600,
              height: 20 / 14,
            ),
          ),
        ],
      );
    }

    return const SizedBox.shrink();
  }
}
