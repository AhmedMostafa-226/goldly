import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:goldly/core/constants/app_colors.dart';

class CustomBotton extends StatelessWidget {
  const CustomBotton({
    super.key,
    required this.onPressed,
    required this.color,
    required this.title,
  });
  final Function() onPressed;
  final String title;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(backgroundColor: color),
      child: Text(
        title,
        style: TextStyle(color: AppColors.white, fontSize: 20.sp),
      ),
    );
  }
}
