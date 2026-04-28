import 'package:eazifly_student/core/extensions/num_extentions.dart';

import 'package:eazifly_student/core/theme/colors/main_colors.dart';
import 'package:eazifly_student/core/theme/text_styles.dart/styles.dart';

import 'package:flutter/material.dart';

class FlexibleHourBody extends StatelessWidget {
  const FlexibleHourBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          "هذه الخدمة غير متاحة في الوقت الحالي",
          style: MainTextStyle.boldTextStyle(fontSize: 14),
        ),
        10.ph,
        Text(
          "سيتم توفير الخدمه في اقرب وقت",
          style: MainTextStyle.boldTextStyle(
            fontSize: 14,
            color: MainColors.primary,
          ),
        ),
      ],
    );
  }
}
