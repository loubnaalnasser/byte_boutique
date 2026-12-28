// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_svg/flutter_svg.dart';
//
// import '../utils/app_color.dart';
//
// /// الشريط السفلي المشترك
// /// الأرقام: 0 الرئيسية، 1 المفضلة، 2 الإشعارات، 3 البروفايل
// class AppBottomNavBar extends StatelessWidget {
//   const AppBottomNavBar({
//     super.key,
//     required this.currentIndex, // الأيقونة الخضرا
//     required this.onTap,
//     required this.onCartTap, // زر السلة اللي بالنص
//   });
//
//   final int currentIndex;
//   final ValueChanged<int> onTap;
//   final VoidCallback onCartTap;
//
//   // (اسم الأيقونة، مكان مركزها من اليسار)
//   static const _items = [
//     ('nav_home', 42.0),
//     ('nav_favorite', 106.0),
//     ('nav_notifications', 268.0),
//     ('nav_profile', 332.0),
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       width: double.infinity,
//       height: 107.h,
//       child: Stack(
//         children: [
//           // الخلفية البيضا مع الانحناء
//           Positioned.fill(
//             child: SvgPicture.asset(
//               'assets/icons/nav_bg.svg',
//               fit: BoxFit.fill,
//             ),
//           ),
//           // الأيقونات الأربعة
//           for (var i = 0; i < _items.length; i++)
//             Positioned(
//               left: _items[i].$2.w - 24.w,
//               top: 65.h - 24.w,
//               child: GestureDetector(
//                 behavior: HitTestBehavior.opaque, // ليسهل الكبس
//                 onTap: () => onTap(i),
//                 child: SizedBox.square(
//                   dimension: 48.w,
//                   child: Center(
//                     child: _icon(
//                       _items[i].$1,
//                       i == currentIndex ? AppColor.primary : AppColor.grey600,
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           // زر السلة
//           Positioned(
//             left: 187.5.w - 28.w,
//             top: 1.h,
//             child: GestureDetector(
//               onTap: onCartTap,
//               child: Container(
//                 width: 56.w,
//                 height: 56.w, // نفس العرض ليضل دائرة
//                 alignment: Alignment.center,
//                 decoration: BoxDecoration(
//                   color: AppColor.primary,
//                   shape: BoxShape.circle,
//                   boxShadow: [
//                     BoxShadow(
//                       color: const Color(0x995B9EE1), // الظل المزرق
//                       blurRadius: 24.r,
//                       offset: Offset(0, 8.h),
//                     ),
//                   ],
//                 ),
//                 child: _icon('nav_cart', AppColor.white),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _icon(String name, Color color) => SvgPicture.asset(
//     'assets/icons/$name.svg',
//     width: 25.w,
//     height: 25.w,
//     colorFilter: ColorFilter.mode(color, BlendMode.srcIn), // تلوين
//   );
// }
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomBottomNavBar extends StatefulWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  final VoidCallback? onCartTap;

  const CustomBottomNavBar({
    Key? key,
    this.currentIndex = 0,
    required this.onTap,
    this.onCartTap,
  }) : super(key: key);

  @override
  State<CustomBottomNavBar> createState() => _CustomBottomNavBarState();
}

class _CustomBottomNavBarState extends State<CustomBottomNavBar> {
  static const String homeSvg = '''
<svg width="22" height="24" viewBox="0 0 22 24" fill="none" xmlns="http://www.w3.org/2000/svg">
  <path d="M16.79 22.75H5.21C2.47 22.75 0.25 20.52 0.25 17.78V10.37C0.25 9.00997 1.09 7.29997 2.17 6.45997L7.56 2.25997C9.18 0.999974 11.77 0.939974 13.45 2.11997L19.63 6.44997C20.82 7.27997 21.75 9.05997 21.75 10.51V17.79C21.75 20.52 19.53 22.75 16.79 22.75ZM8.48 3.43997L3.09 7.63997C2.38 8.19997 1.75 9.46997 1.75 10.37V17.78C1.75 19.69 3.3 21.25 5.21 21.25H16.79C18.7 21.25 20.25 19.7 20.25 17.79V10.51C20.25 9.54997 19.56 8.21997 18.77 7.67997L12.59 3.34997C11.45 2.54997 9.57 2.58997 8.48 3.43997Z" fill="#34C759"/>
  <path d="M11 18.75C10.59 18.75 10.25 18.41 10.25 18V15C10.25 14.59 10.59 14.25 11 14.25C11.41 14.25 11.75 14.59 11.75 15V18C11.75 18.41 11.41 18.75 11 18.75Z" fill="#34C759"/>
</svg>
''';

  static const String heartSvg = '''
<svg width="24" height="24" viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
  <path d="M15.696 4C18.871 4 21 6.98 21 9.755C21 15.388 12.161 20 12 20C11.839 20 3 15.388 3 9.755C3 6.98 5.129 4 8.304 4C10.119 4 11.311 4.905 12 5.711C12.689 4.905 13.881 4 15.696 4Z" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round" stroke="#707B81"/>
</svg>
''';

  static const String bellSvg = '''
<svg width="24" height="24" viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
  <path d="M18.2395 8.97519L17.395 9.07104V9.07104L18.2395 8.97519ZM18.6867 12.9153L19.5313 12.8194V12.8194L18.6867 12.9153ZM5.31328 12.9153L4.4687 12.8194V12.8194L5.31328 12.9153ZM5.76046 8.97519L6.60504 9.07104V9.07104L5.76046 8.97519ZM4.44779 14.8721L3.80053 14.3212H3.80053L4.44779 14.8721ZM19.5522 14.8721L18.905 15.4231V15.4231L19.5522 14.8721ZM14.2699 4.37366H13.4199C13.4199 4.73699 13.6509 5.06014 13.9946 5.17783L14.2699 4.37366ZM9.73005 4.37366L10.0054 5.17783C10.3491 5.06014 10.5801 4.73699 10.5801 4.37366H9.73005ZM15.7959 20.2983C15.9607 19.8587 15.7379 19.3688 15.2983 19.2041C14.8587 19.0393 14.3688 19.2621 14.2041 19.7017L15 20L15.7959 20.2983ZM9.79594 19.7017C9.63119 19.2621 9.14129 19.0393 8.7017 19.2041C8.26212 19.3688 8.03932 19.8587 8.20406 20.2983L9 20L9.79594 19.7017ZM17.7772 18V17.15H6.22281V18V18.85H17.7772V18ZM18.2395 8.97519L17.395 9.07104L17.8421 13.0111L18.6867 12.9153L19.5313 12.8194L19.0841 8.87933L18.2395 8.97519ZM5.31328 12.9153L6.15785 13.0111L6.60504 9.07104L5.76046 8.97519L4.91589 8.87933L4.4687 12.8194L5.31328 12.9153ZM4.44779 14.8721L5.09504 15.4231C5.68458 14.7305 6.05729 13.8972 6.15785 13.0111L5.31328 12.9153L4.4687 12.8194C4.40819 13.3526 4.18231 13.8727 3.80053 14.3212L4.44779 14.8721ZM18.6867 12.9153L17.8421 13.0111C17.9427 13.8972 18.3154 14.7305 18.905 15.4231L19.5522 14.8721L20.1995 14.3212C19.8177 13.8727 19.5918 13.3526 19.5313 12.8194L18.6867 12.9153ZM6.22281 18V17.15C5.60233 17.15 5.17293 16.8442 4.97753 16.4998C4.79052 16.1703 4.79219 15.7789 5.09504 15.4231L4.44779 14.8721L3.80053 14.3212C3.00636 15.2541 2.98135 16.4267 3.49901 17.3389C4.00829 18.2363 5.01492 18.85 6.22281 18.85V18ZM17.7772 18V18.85C18.9851 18.85 19.9917 18.2363 20.501 17.3389C21.0187 16.4267 20.9936 15.2541 20.1995 14.3212L19.5522 14.8721L18.905 15.4231C19.2078 15.7789 19.2095 16.1703 19.0225 16.4998C18.8271 16.8442 18.3977 17.15 17.7772 17.15V18ZM14.2699 4.37366H15.1199V4.26995H14.2699H13.4199V4.37366H14.2699ZM18.2395 8.97519L19.0841 8.87933C18.7998 6.37421 16.943 4.39044 14.5453 3.56949L14.2699 4.37366L13.9946 5.17783C15.8817 5.82395 17.1977.32706 17.395 9.07104L18.2395 8.97519ZM9.73005 4.37366H10.5801V4.26995H9.73005H8.88005V4.37366H9.73005ZM5.76046 8.97519L6.60504 9.07104C6.80298 7.32706 8.1183 5.82395 10.0054 5.17783L9.73005 4.37366L9.45472 3.56949C7.05701 4.39044 5.20021 6.37421 4.91589 8.87933L5.76046 8.97519ZM12 2V2.85C12.7842 2.85 13.4199 3.48573 13.4199 4.26995H14.2699H15.1199C15.1199 2.54685 13.7231 1.15 12 1.15V2ZM12 2V1.15C10.2769 1.15 8.88005 2.54685 8.88005 4.26995H9.73005H10.5801C10.5801 3.48573 11.2158 2.85 12 2.85V2ZM15 20L14.2041 19.7017C13.8965 20.5223 13.0445 21.15 12 21.15V22V22.85C13.7255 22.85 15.2301 21.8081 15.7959 20.2983L15 20ZM12 22V21.15C10.9555 21.15 10.1035 20.5223 9.79594 19.7017L9 20L8.20406 20.2983C8.76991 21.8081 10.2745 22.85 12 22.85V22Z" fill="#707B81"/>
</svg>
''';

  static const String profileSvg = '''
<svg width="24" height="24" viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
  <path d="M12.1596 11.62C12.1296 11.62 12.1096 11.62 12.0796 11.62C12.0296 11.61 11.9596 11.61 11.8996 11.62C8.9996 11.53 6.8096 9.25 6.8096 6.44C6.8096 3.58 9.1396 1.25 11.9996 1.25C14.8596 1.25 17.1896 3.58 17.1896 6.44C17.1796 9.25 14.9796 11.53 12.1896 11.62C12.1796 11.62 12.1696 11.62 12.1596 11.62ZM11.9996 2.75C9.9696 2.75 8.3096 4.41 8.3096 6.44C8.3096 8.44 9.8696 10.05 11.8596 10.12C11.9096 10.11 12.0496 10.11 12.1796 10.12C14.1396 10.03 15.6796 8.42 15.6896 6.44C15.6896 4.41 14.0296 2.75 11.9996 2.75Z" fill="#707B81"/>
  <path d="M12.1696 22.55C10.2096 22.55 8.23961 22.05 6.74961 21.05C5.35961 20.13 4.59961 18.87 4.59961 17.5C4.59961 16.13 5.35961 14.86 6.74961 13.93C9.74961 11.94 14.6096 11.94 17.5896 13.93C18.9696 14.85 19.7396 16.11 19.7396 17.48C19.7396 18.85 18.9796 20.12 17.5896 21.05C16.0896 22.05 14.1296 22.55 12.1696 22.55ZM7.57961 15.19C6.61961 15.83 6.09961 16.65 6.09961 17.51C6.09961 18.36 6.62961 19.18 7.57961 19.81C10.0696 21.48 14.2696 21.48 16.7596 19.81C17.7196 19.17 18.2396 18.35 18.2396 17.49C18.2396 16.64 17.7096 15.82 16.7596 15.19C14.2696 13.53 10.0696 13.53 7.57961 15.19Z" fill="#707B81"/>
</svg>
''';

  static const String bagSvg = '''
<svg width="24" height="24" viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
  <path d="M7.5 7.67001V6.70001C7.5 4.45001 9.31 2.24001 11.56 2.03001C14.24 1.77001 16.5 3.88001 16.5 6.51001V7.89001" stroke-width="1.5" stroke-miterlimit="10" stroke-linecap="round" stroke-linejoin="round" stroke="white"/>
  <path d="M9.00001 22H15C19.02 22 19.74 20.39 19.95 18.43L20.7 12.43C20.97 9.99 20.27 8 16 8H8.00001C3.73001 8 3.03001 9.99 3.30001 12.43L4.05001 18.43C4.26001 20.39 4.98001 22 9.00001 22Z" stroke-width="1.5" stroke-miterlimit="10" stroke-linecap="round" stroke-linejoin="round" stroke="white"/>
  <path d="M15.4955 12H15.5045" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" stroke="white"/>
  <path d="M8.49451 12H8.50349" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" stroke="white"/>
</svg>
''';

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 106.h, // ارتفاع 106 من Figma
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.topCenter,
        children: [
          Positioned.fill(child: CustomPaint(painter: _BottomBarPainter())),
          Positioned(
            left: 0,
            right: 0,
            bottom: 16.h,
            child: Row(
              children: [
                Expanded(
                  child: _buildNavItem(
                    svg: homeSvg,
                    onTap: () => widget.onTap(0),
                    width: 22.w,
                    height: 24.h,
                  ),
                ),
                Expanded(
                  child: _buildNavItem(
                    svg: heartSvg,
                    onTap: () => widget.onTap(1),
                    width: 24.w,
                    height: 24.h,
                  ),
                ),
                Expanded(child: SizedBox()),
                Expanded(
                  child: _buildNavItem(
                    svg: bellSvg,
                    onTap: () => widget.onTap(2),
                    width: 24.w,
                    height: 24.h,
                  ),
                ),
                Expanded(
                  child: _buildNavItem(
                    svg: profileSvg,
                    onTap: () => widget.onTap(3),
                    width: 24.w,
                    height: 24.h,
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            top: 0,
            child: GestureDetector(
              onTap: widget.onCartTap ?? () {},
              child: Container(
                width: 56.w,
                height: 56.w,
                decoration: BoxDecoration(
                  color: const Color(0xFF34C759), // أخضر Figma
                  borderRadius: BorderRadius.circular(30.r),
                  boxShadow: const [
                    BoxShadow(
                      color: Color.fromRGBO(91, 158, 225, 0.60), // #5B9EE1 60%
                      offset: Offset(0, 8),
                      blurRadius: 24,
                      spreadRadius: 0,
                    ),
                  ],
                ),
                alignment: Alignment.center,
                child: SvgPicture.string(bagSvg, width: 24.w, height: 24.h),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem({
    required String svg,
    required VoidCallback onTap,
    required double width,
    required double height,
  }) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Center(
        child: SvgPicture.string(svg, width: width, height: height),
      ),
    );
  }
}

class _BottomBarPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;

    final Path path = Path();
    path.moveTo(0, 44.h);
    path.lineTo(100.w, 44.h);

    path.cubicTo(132.w, 44.h, 158.w, 64.h, w / 2, 64.h);

    path.cubicTo(w - 158.w, 64.h, w - 132.w, 44.h, w - 100.w, 44.h);

    path.lineTo(w, 44.h);
    path.lineTo(w, h);
    path.lineTo(0, h);
    path.close();

    // ظل الشريط من Figma: X -1.5, Y 0, Blur 4, #83AAD1 12%
    final Paint shadowPaint = Paint()
      ..color = const Color.fromRGBO(131, 170, 209, 0.12)
      ..maskFilter = MaskFilter.blur(BlurStyle.normal, 2.r);
    canvas.save();
    canvas.translate(-1.5.w, 0);
    canvas.drawPath(path, shadowPaint);
    canvas.restore();

    // الخلفية البيضاء
    final Paint fillPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;
    canvas.drawPath(path, fillPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
