import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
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
      icon: Icon(
        isLiked ? Icons.favorite : Icons.favorite_border,
        color: isLiked
            ? (widget.activeColor ?? AppColor.red)
            : (widget.inactiveColor ?? AppColor.grey600),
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
