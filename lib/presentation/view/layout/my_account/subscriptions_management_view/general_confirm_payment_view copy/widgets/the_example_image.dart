import 'package:eazifly_student/presentation/view/subscription_details_view/widgets/imports.dart';

class TheExampleImage extends StatelessWidget {
  const TheExampleImage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 16.h),
      height: 166.63.h,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: 12.cr,
        color: MainColors.inputFill,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "مثال لطريقة التحويل",
            style: MainTextStyle.boldTextStyle(
              fontSize: 12,
              color: MainColors.onSecondary,
            ),
          ),
          8.ph,
          Text(
            "قم بأخد سكرين شوت من المبلغ المحول كما في المثال ",
            style: MainTextStyle.boldTextStyle(
              fontSize: 12,
              color: MainColors.primary,
            ),
          ),
          4.ph,
          Align(
            alignment: Alignment.center,
            child: SvgPicture.asset(
              Assets.iconsAboutAppIcon,
              height: 60.h,
              width: 60.w,
            ),
          ),
        ],
      ),
    );
  }
}