// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
//
// import '../utils/app_color.dart';
// import '../utils/text_styles.dart';
//
// class AppButton extends StatelessWidget {
//   const AppButton({
//     super.key,
//     required this.text,
//     required this.onPressed,
//     this.color = AppColor.primary, // لون الخلفية (أخضر إذا ما حددتي)
//     this.textColor = AppColor.white,
//   });
//
//   final String text;
//   final VoidCallback onPressed; // شو بيصير عند الكبس
//   final Color color;
//   final Color textColor;
//
//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       width: double.infinity, // بعرض المكان كله
//       height: 50.h,
//       child: ElevatedButton(
//         style: ElevatedButton.styleFrom(
//           backgroundColor: color,
//           elevation: 0,
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(13.r),
//           ),
//         ),
//         onPressed: onPressed,
//         child: Text(
//           text,
//           style: TextStyles.rSemiBold16Grey900
//               .copyWith(color: textColor, fontSize: 14.sp)
//               .copyWith(fontFamily: 'Raleway'),
//         ),
//       ),
//     );
//   }
// }
