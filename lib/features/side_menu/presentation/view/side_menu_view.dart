// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
//
// import '../../../../core/services/storage_service.dart';
// import '../../../../core/utils/app_color.dart';
// import '../../../../core/utils/text_styles.dart';
// import '../widget/side_menu_item.dart';
//
// /// القائمة الجانبية
// class SideMenuView extends StatelessWidget {
//   const SideMenuView({
//     super.key,
//     required this.name,
//     required this.onItemTap,
//     required this.onSignedOut,
//     this.imageUrl,
//   });
//
//   final String name; // اسم المستخدم
//   final String? imageUrl; // صورته من الـ API (إذا ما في، منعرض صورة التصميم)
//   final ValueChanged<String> onItemTap; // بترجع اسم السطر اللي انكبس
//   final VoidCallback onSignedOut; // شو بيصير بعد تسجيل الخروج
//
//   // سطور القائمة: (الأيقونة، الاسم)
//   static const _items = [
//     ('ic_profile', 'Profile'),
//     ('ic_cart', 'My Cart'),
//     ('ic_favorite', 'Favorite'),
//     ('ic_orders', 'Orders'),
//     ('ic_notifications', 'Notifications'),
//     ('ic_settings', 'Settings'),
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     return Drawer(
//       width: double.infinity, // بعرض الشاشة كلها
//       backgroundColor: AppColor.grey900,
//       shape: const RoundedRectangleBorder(), // بدون زوايا دائرية
//       child: ListView(
//         // ListView: لو الشاشة صغيرة بتنزل لتحت بدون خطأ
//         padding: EdgeInsets.only(top: 78.h),
//         children: [
//           // صورة المستخدم
//           Align(
//             alignment: Alignment.centerLeft,
//             child: Padding(
//               padding: EdgeInsets.only(left: 36.w),
//               child: CircleAvatar(
//                 radius: 48.r,
//                 backgroundImage: imageUrl == null
//                     ? const AssetImage('assets/images/avatar.png')
//                           as ImageProvider
//                     : NetworkImage(imageUrl!),
//               ),
//             ),
//           ),
//           SizedBox(height: 14.h),
//           // اسم المستخدم
//           Padding(
//             padding: EdgeInsets.only(left: 35.w),
//             child: Text(
//               name,
//               style: TextStyles.rMedium20White.copyWith(fontFamily: 'Raleway'),
//             ),
//           ),
//           SizedBox(height: 39.h),
//           // السطور الستة
//           for (final (icon, title) in _items)
//             SideMenuItem(
//               icon: icon,
//               title: title,
//               onTap: () => onItemTap(title),
//             ),
//           SizedBox(height: 23.h),
//           // الخط الأبيض الفاصل
//           Divider(
//             color: AppColor.white,
//             thickness: 2,
//             height: 2,
//             indent: 31.w,
//             endIndent: 34.w,
//           ),
//           SizedBox(height: 13.h),
//           // تسجيل الخروج: بيمسح التوكن
//           SideMenuItem(
//             icon: 'ic_logout',
//             title: 'Sign Out',
//             showArrow: false,
//             onTap: () async {
//               await StorageService.clearToken();
//               onSignedOut();
//             },
//           ),
//         ],
//       ),
//     );
//   }
// }
