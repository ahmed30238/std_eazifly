import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../theme/colors/main_colors.dart';

class CustomStepper extends StatelessWidget {
  final MainAxisAlignment? rowAlignment;
  final int stepperIndex;
  final double? centerItemPadding;
  final int stepperBars;
  const CustomStepper({
    super.key,
    required this.stepperIndex,
    required this.stepperBars,
    this.rowAlignment,
    this.centerItemPadding,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: rowAlignment ?? MainAxisAlignment.spaceEvenly,
      children: List.generate(stepperBars, (index) {
        log("${(stepperBars / 2).floor()}");
        return Container(
          margin: EdgeInsets.symmetric(
            horizontal: index == (stepperBars / 2).floor()
                ? centerItemPadding ?? 0
                : 0,
          ),
          width: 80.w,
          height: 4.h,
          decoration: BoxDecoration(
            color: stepperIndex >= index
                ? MainColors.onSecondary
                : MainColors.surfaceVariant,
            borderRadius: BorderRadius.circular(4.r),
          ),
        );
      }),
    );
  }
}
