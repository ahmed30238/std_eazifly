import 'package:eazifly_student/core/component/avatar_image.dart';
import 'package:eazifly_student/presentation/view/subscription_details_view/widgets/imports.dart';

class StackDesignState extends StatelessWidget {
  final String orderId;
  final String state;
  final String image;
  final String programId;

  const StackDesignState({
    super.key,
    required this.state,
    required this.image,
    required this.orderId,
    required this.programId,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        AvatarImage(imageUrl: image, height: 160.h, width: double.infinity),
        Container(
          height: 160.h,
          color: MainColors.onPrimary.withValues(alpha: .5),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SvgPicture.asset(
              state == "success"
                  ? Assets.iconsEnsureRequest
                  : state == "danger"
                  ? Assets.iconsRejectRequest
                  : Assets.iconsUnderReviewing,
            ),
            8.ph,
            Text(
              state == "success"
                  ? "تم تأكيد طلبك بنجاج"
                  : state == "primary"
                  ? "في مرحلة المراجعة "
                  : "تم رفض الطلب",
              style: MainTextStyle.boldTextStyle(
                fontSize: 15,
                color: state != "danger"
                    ? MainColors.background
                    : MainColors.error,
              ),
            ),
            4.ph,
            Text(
              state == "success"
                  ? "أضغط للتوجهة الي إعداد البرنامج"
                  : state == "primary"
                  ? "سيتم إخطارك بإشعار عند تاكيد الطلب"
                  : "برجاء التواصل مع الإدارة لاعادة الاشتراك في البرنامج",
              style: MainTextStyle.boldTextStyle(
                fontSize: 15,
                color: MainColors.background,
              ),
            ),
            8.ph,
            if (state == "success")
              CustomLowSizeButton(
                text: "توجهه",
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    arguments: {"orderId": orderId, "programId": programId},
                    RoutePaths.groupPackageManagement,
                  );
                },
                textColor: MainColors.background,
                btnColor: MainColors.primary,
                width: 99.w,
                height: 29.h,
              ),
          ],
        ),
      ],
    );
  }
}
