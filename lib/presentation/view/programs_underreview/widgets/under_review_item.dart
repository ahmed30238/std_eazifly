import 'dart:developer';
import 'package:eazifly_student/presentation/controller/chats/chats_cubit.dart';
import 'package:eazifly_student/presentation/view/programs_underreview/widgets/stack_design_state.dart';
import 'package:eazifly_student/presentation/view/subscription_details_view/widgets/imports.dart';

class UnderReviewItem extends StatelessWidget {
  final String state;
  final String image;
  final String orderId;
  final String programId;
  final String programTitle;

  const UnderReviewItem({
    super.key,
    required this.state,
    required this.image,
    required this.orderId,
    required this.programId,
    required this.programTitle,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: state == "success"
          ? () {
              Navigator.pushNamed(
                arguments: {
                  "orderId": orderId,
                  "programId": programId,
                }, // orderId

                context,
                RoutePaths.groupPackageManagement,
              );
            }
          : state == "danger"
          ? () {
              customAdaptiveDialog(
                context,
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  height: 174.h,
                  width: 343.w,
                  decoration: BoxDecoration(
                    color: MainColors.background,
                    borderRadius: 20.cr,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      24.ph,
                      Text(
                        "نأسف لقد تم رفض طلبك",
                        style: MainTextStyle.boldTextStyle(fontSize: 16),
                      ),
                      8.ph,
                      Text(
                        "تم رفض طلب التسجيل الخاص بك بسبب :هذا النص هو جزء من عملية تحسين تجربة المستخدم من خلال النص. ",
                        style: MainTextStyle.mediumTextStyle(
                          fontSize: 12,
                          color: MainColors.onSurfaceSecondary,
                        ),
                      ),
                      24.ph,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CustomLowSizeButton(
                            textColor: MainColors.background,
                            height: 34.h,
                            text: "إعادة المحاولة",
                            btnColor: MainColors.primary,
                            borderRadius: 16.cr,
                            width: 128.5.w,
                            fontSize: 12,
                            onTap: () {
                              Navigator.pushNamed(
                                arguments: 1, //TODO itemId,
                                context,
                                RoutePaths.completePaymentProcessScreen,
                              );
                            },
                          ),
                          16.pw,
                          CustomLowSizeButton(
                            text: "التواصل مع الإدارة",
                            textColor: MainColors.background,
                            height: 34.h,
                            btnColor: MainColors.primary,
                            fontSize: 12,
                            borderRadius: 16.cr,
                            width: 128.5.w,
                            onTap: () {
                              log(orderId);
                              Navigator.pushNamed(
                                context,
                                RoutePaths.dmViewPath,
                                arguments: {
                                  "cubit": ChatsCubit.get(context),
                                  "isReport": true,
                                  "orderId": orderId,
                                  "problemState": "جاري",
                                },
                              );
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            }
          : () {
              log("order id is $orderId");
            },
      child: Container(
        clipBehavior: Clip.antiAliasWithSaveLayer,
        height: 238.h,
        width: double.infinity,
        decoration: BoxDecoration(
          border: Border.all(color: MainColors.surfaceVariant),
          borderRadius: 8.cr,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Text(
                programTitle,
                style: MainTextStyle.boldTextStyle(
                  fontSize: 20,
                  color: MainColors.primary,
                ),
              ),
            ),
            16.ph,
            StackDesignState(
              image: image,
              orderId: orderId,
              state: state,
              programId: programId,
            ),
          ],
        ),
      ),
    );
  }
}
