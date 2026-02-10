import 'package:flutter/material.dart';
import 'package:goldly/core/constants/app_colors.dart';
import 'package:goldly/core/constants/app_strings.dart';
import 'package:goldly/core/widgets/custom_botton.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: double.infinity,
            child: CustomBotton(
              onPressed: () {},
              color: AppColors.gold,
              title: AppStrings.gold,
            ),
          ),
          SizedBox(
            width: double.infinity,
            child: CustomBotton(
              onPressed: () {},
              color: AppColors.silver,
              title: AppStrings.silver,
            ),
          ),
        ],
      ),
    );
  }
}
