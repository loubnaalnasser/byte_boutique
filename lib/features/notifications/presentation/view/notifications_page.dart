import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/utils/app_color.dart';
import '../../../../core/utils/text_styles.dart';
import '../../../../core/widget/custom_back_button.dart';
import '../../data/model/notification_model.dart';
import '../widget/notification_section.dart';

class NotificationsPage extends StatefulWidget {
  const NotificationsPage({super.key});

  @override
  State<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage> {
  bool _isDeleting = false;

  final List<NotificationModel> _recent = const [
    NotificationModel(
      id: '1',
      type: NotificationType.purchase,
      title: 'Thanks you for purchasing',
      description: 'Your order will be shipped in 2-4 days',
      imageUrl:
          'https://fakestoreapi.com/img/71-3HjGNDUL._AC_SY879._SX._UX._SY._UY_.jpg',
      timeAgo: '7 min ago',
      isHighlighted: true,
    ),
    NotificationModel(
      id: '2',
      type: NotificationType.offer,
      title: 'We Have New Products With Offers',
      imageUrl: 'https://fakestoreapi.com/img/81fPKd-2AYL._AC_SL1500_.jpg',
      timeAgo: '40 min ago',
      newPrice: 364.95,
      oldPrice: 260.00,
    ),
  ];

  final List<NotificationModel> _yesterday = const [
    NotificationModel(
      id: '3',
      type: NotificationType.offer,
      title: 'We Have New Products With Offers',
      imageUrl: 'https://fakestoreapi.com/img/81fPKd-2AYL._AC_SL1500_.jpg',
      timeAgo: '40 min ago',
      newPrice: 364.95,
      oldPrice: 260.00,
    ),
    NotificationModel(
      id: '4',
      type: NotificationType.offer,
      title: 'We Have New Products With Offers',
      imageUrl: 'https://fakestoreapi.com/img/81fPKd-2AYL._AC_SL1500_.jpg',
      timeAgo: '40 min ago',
      newPrice: 364.95,
      oldPrice: 260.00,
    ),
  ];

  // TODO: لا تُسقطي الإشعارات الأقدم عند غياب عنوان لها في الصورة
  final List<NotificationModel> _older = const [];

  void _onDeleteTap() {}

  @override
  Widget build(BuildContext context) {
    final bool isEmpty =
        _recent.isEmpty && _yesterday.isEmpty && _older.isEmpty;

    return Scaffold(
      backgroundColor: AppColor.grey50, // #F7F7F9
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 4.h), // Top 48 مع SafeArea (~44)
            // ── Top Bar (Frame 313: 335×44) ──
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: SizedBox(
                height: 44.h,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CustomBackButton(
                          color: AppColor.white,
                          iconColor: AppColor.grey900,
                          size: 44,
                          iconSize: 14,
                          onPressed: () => Navigator.maybePop(context),
                        ),

                        GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: _isDeleting ? null : _onDeleteTap,
                          child: SvgPicture.asset(
                            'assets/icons/delete.svg',
                            width: 44.r,
                            height: 44.r,
                          ),
                        ),
                      ],
                    ),
                    Text(
                      'Notifications',
                      style: TextStyles.rSemiBold16.copyWith(height: 20 / 16),
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 16.h),
            // ── Content ──
            Expanded(
              child: isEmpty
                  ? _buildEmptyState()
                  : ListView(
                      padding: EdgeInsets.only(bottom: 24.h),
                      children: [
                        if (_recent.isNotEmpty) ...[
                          NotificationSection(
                            title: 'Recent',
                            items: _recent,
                            gapAfterTitle: 16,
                            onItemTap: (n) {},
                          ),
                          if (_yesterday.isNotEmpty) SizedBox(height: 40.h),
                        ],
                        if (_yesterday.isNotEmpty)
                          NotificationSection(
                            title: 'Yesterday',
                            items: _yesterday,
                            gapAfterTitle: 20,
                            onItemTap: (n) {},
                          ),
                        if (_older.isNotEmpty) ...[
                          SizedBox(height: 40.h),
                          NotificationSection(
                            title: 'Older',
                            items: _older,
                            gapAfterTitle: 16,
                            onItemTap: (n) {},
                          ),
                        ],
                      ],
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Text(
        'No notifications yet',
        style: TextStyles.pMedium14.copyWith(color: AppColor.grey600),
      ),
    );
  }
}
