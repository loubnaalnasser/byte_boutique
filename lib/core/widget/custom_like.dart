import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:project1/core/utils/app_color.dart';

class CustomLike extends StatefulWidget {
  final bool isLiked;
  final VoidCallback onTap;
  final double size;
  final Color? activeColor;
  final Color? inactiveColor;

  const CustomLike({
    super.key,
    required this.isLiked,
    required this.onTap,
    this.size = 24.0,
    this.activeColor,
    this.inactiveColor,
  });

  @override
  State<CustomLike> createState() => _CustomLikeState();
}

class _CustomLikeState extends State<CustomLike> {
  late bool isLiked;

  @override
  void initState() {
    isLiked = widget.isLiked;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return IconButton(
      iconSize: widget.size.r, // التجاوب داخلي هنا
      padding: EdgeInsets.zero,
      constraints: const BoxConstraints(),
      icon: isLiked
          ? SizedBox.square(
              dimension: widget.size.r,
              child: Center(
                child: SvgPicture.asset(
                  'assets/icons/heart_red.svg',
                  width: widget.size.r * 0.83,
                ),
              ),
            )
          : SvgPicture.asset(
              'assets/icons/heart.svg',
              width: widget.size.r,
              height: widget.size.r,
              colorFilter: ColorFilter.mode(
                widget.inactiveColor ?? AppColor.grey600,
                BlendMode.srcIn,
              ),
            ),
      onPressed: () {
        setState(() {
          // Toggle the like state
          isLiked = !isLiked;
        });
        widget.onTap();
      },
    );
  }
}
