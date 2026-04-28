import 'package:eazifly_student/core/component/custom_appbar.dart';
import 'package:eazifly_student/core/extensions/context.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class GoalsViewAppbar extends StatelessWidget implements PreferredSizeWidget {
  const GoalsViewAppbar({super.key});

  @override
  Widget build(BuildContext context) {
    var lang = context.loc!;

    return CustomAppBar(
      context,
      isCenterTitle: true,
      mainTitle: lang.goals,
      leadingText: lang.back,
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight.h);
}
