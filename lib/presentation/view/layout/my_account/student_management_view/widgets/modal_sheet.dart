import 'package:eazifly_student/presentation/view/subscription_details_view/widgets/imports.dart';

Future<dynamic> childrenModalSheet(BuildContext context) {
  return showModalSheet(
    minHeight: 100.h,
    maxHeight: 100.h,
    isFixedSize: true,
    context,
    widget: Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      height: 100.h,
      width: 375.w,
      decoration: BoxDecoration(
        borderRadius: 12.cr,
        color: MainColors.background,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          24.ph,

          InkWell(
            onTap: () {},
            child: SizedBox(
              height: 45.h,
              child: Text(
                "حذف الطالب",
                style: MainTextStyle.boldTextStyle(fontSize: 14),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
