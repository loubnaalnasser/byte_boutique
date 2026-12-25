import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// رسمة زخرفية ومكانها على الشاشة (القياسات من Figma: 375 × 812)
class PageDecoration {
  const PageDecoration(this.name, this.left, this.top, this.width);

  final String name; // اسم الصورة بمجلد assets/images
  final double left; // البعد عن اليسار
  final double top; // البعد عن فوق
  final double width; // العرض
}

/// محتوى صفحة وحدة من الأونبوردنغ (منستعمله 3 مرات بدل تكرار الكود)
class OnboardingData {
  const OnboardingData({
    required this.title,
    required this.titleStyle,
    required this.titleTop,
    required this.decorations,
    this.subtitle,
  });

  final String title; // العنوان الكبير
  final TextStyle Function() titleStyle; // شكل خط العنوان
  final double titleTop; // مكان العنوان من فوق
  final String? subtitle; // النص الصغير (الصفحة الأولى ما فيها)
  final List<PageDecoration> decorations; // رسومات الصفحة
}

/// بترسم صفحة وحدة حسب المعلومات اللي بتوصلها
class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key, required this.data});

  final OnboardingData data;

  @override
  Widget build(BuildContext context) {
    // Stack: منحط العناصر فوق بعض، وكل عنصر بمكانه بالضبط
    return Stack(
      children: [
        // الرسومات
        for (final item in data.decorations)
          Positioned(
            left: item.left.w,
            top: item.top.h,
            child: Image.asset('assets/images/${item.name}.png', width: item.width.w),
          ),
        // العنوان
        Positioned(
          top: data.titleTop.h,
          left: 0,
          right: 0,
          child: Text(data.title, textAlign: TextAlign.center, style: data.titleStyle()),
        ),
        // النص الصغير
        if (data.subtitle != null)
          Positioned(
            top: 448.h,
            left: 0,
            right: 0,
            child: Text(
              data.subtitle!,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 16.sp,
                height: 1.5, // المسافة بين السطرين
                color: const Color(0xFFD8D8D8),
              ),
            ),
          ),
      ],
    );
  }
}
