import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/utils/app_color.dart';
import '../../../../core/utils/text_styles.dart';
import '../../../../core/widget/custom_back_button.dart';
import '../../../../core/widget/custom_bottom_navigation_bar.dart';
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

  final List<NotificationModel> _older = const [];

  void _onDeleteTap() {}

  @override
  Widget build(BuildContext context) {
    final bool isEmpty =
        _recent.isEmpty && _yesterday.isEmpty && _older.isEmpty;

    return Scaffold(
      backgroundColor: AppColor.grey50,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: SizedBox(
                height: 44,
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
                            width: 44,
                            height: 44,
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
            const SizedBox(height: 16),
            Expanded(
              child: isEmpty
                  ? _buildEmptyState()
                  : ListView(
                      padding: const EdgeInsets.only(bottom: 32),
                      children: [
                        if (_recent.isNotEmpty) ...[
                          NotificationSection(
                            title: 'Recent',
                            items: _recent,
                            gapAfterTitle: 16,
                            onItemTap: (n) {},
                          ),
                          if (_yesterday.isNotEmpty) const SizedBox(height: 40),
                        ],
                        if (_yesterday.isNotEmpty)
                          NotificationSection(
                            title: 'Yesterday',
                            items: _yesterday,
                            gapAfterTitle: 20,
                            onItemTap: (n) {},
                          ),
                        if (_older.isNotEmpty) ...[
                          const SizedBox(height: 40),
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
      bottomNavigationBar: AppBottomNavBar(
        currentIndex: 2,
        onTap: (index) {
          if (index == 0) {
            Navigator.pushNamedAndRemoveUntil(context, '/home', (_) => false);
          } else if (index == 1) {
            Navigator.pushReplacementNamed(context, '/favorite');
          } else if (index == 2) {
            return;
          } else if (index == 3) {
            Navigator.pushReplacementNamed(context, '/profile');
          }
        },
        onCartTap: () => Navigator.pushNamed(context, '/cart'),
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
