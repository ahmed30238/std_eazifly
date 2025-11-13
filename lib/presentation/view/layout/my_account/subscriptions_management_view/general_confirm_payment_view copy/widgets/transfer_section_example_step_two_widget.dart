import 'package:eazifly_student/presentation/controller/my_account_controllers/subscriptionmanagement_cubit.dart';
import 'package:eazifly_student/presentation/view/subscription_details_view/widgets/imports.dart';

class TransferSectionExampleStepTwoWidget extends StatelessWidget {
  const TransferSectionExampleStepTwoWidget({
    super.key,
    required this.isUpgrade,
    required this.subscriptionmanagementCubit,
  });

  final bool isUpgrade;
  final SubscriptionManagementCubit subscriptionmanagementCubit;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        isUpgrade
            ? subscriptionmanagementCubit
            .pickupgradeOrderImageFroGallery()
            : subscriptionmanagementCubit.pickOrderImageFromGallery();
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 16.h),
        height: 98.h,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: 12.cr,
          color: MainColors.inputFill,
        ),
        child: BlocBuilder(
          bloc: subscriptionmanagementCubit,
          builder: (context, state) {
            final image = isUpgrade
                ? subscriptionmanagementCubit.upgradeOrderImage
                : subscriptionmanagementCubit.renewOrderImage;
            return Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  "2",
                  style: MainTextStyle.boldTextStyle(
                    fontSize: 12,
                    color: MainColors.onSecondary,
                  ),
                ),
                20.pw,
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "قم برفع صورة  التحويل هنا",
                      style: MainTextStyle.boldTextStyle(
                        fontSize: 12,
                        color: MainColors.onSecondary,
                      ),
                    ),
                    8.ph,
                    Container(
                      width: 68.w,
                      height: 34.h,
                      decoration: BoxDecoration(
                        color: MainColors.surface,
                        borderRadius: 16.cr,
                      ),
                      child: SvgPicture.asset(
                        Assets.iconsUploadImage,
                        fit: BoxFit.scaleDown,
                      ).center(),
                    ),
                  ],
                ),
                if (image != null) ...[
                  const Spacer(),
                  ClipRRect(
                    borderRadius: 16.cr,
                    child: Image.file(
                      image,
                      height: 84.h,
                      width: 104.w,
                      fit: BoxFit.cover,
                    ),
                  ),
                ],
              ],
            );
          },
        ),
      ),
    );
  }
}