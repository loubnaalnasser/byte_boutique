// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
//
// import '../../../../core/utils/text_styles.dart';
//
// /// سطر واحد بالقائمة: أيقونة + اسم + سهم
// class SideMenuItem extends StatelessWidget {
//   const SideMenuItem({
//     super.key,
//     required this.icon,
//     required this.title,
//     required this.onTap,
//     this.showArrow = true,
//   });
//
//   final String icon; // اسم صورة الأيقونة
//   final String title;
//   final VoidCallback onTap;
//   final bool showArrow; // Sign Out ما إلو سهم
//
//   Widget _image(String name) =>
//       Image.asset('assets/images/$name.png', width: 25.w, height: 25.w);
//
//   @override
//   Widget build(BuildContext context) {
//     return InkWell(
//       onTap: onTap,
//       child: SizedBox(
//         height: 53.h, // المسافة بين السطور
//         child: Row(
//           children: [
//             SizedBox(width: 28.w),
//             _image(icon),
//             SizedBox(width: 21.w),
//             Expanded(
//               child: Text(
//                 title,
//                 style: TextStyles.rMedium20White
//                     .copyWith(fontSize: 16.sp)
//                     .copyWith(fontFamily: 'Raleway'),
//               ),
//             ),
//             if (showArrow) _image('ic_arrow'),
//             SizedBox(width: 42.w),
//           ],
//         ),
//       ),
//     );
//   }
// }
