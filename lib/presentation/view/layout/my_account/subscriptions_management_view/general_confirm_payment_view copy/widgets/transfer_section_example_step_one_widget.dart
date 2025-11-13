import 'package:eazifly_student/presentation/controller/add_to_library_package_details_controller/addtolibrarypackagedetails_state.dart';
import 'package:eazifly_student/presentation/controller/my_account_controllers/subscriptionmanagement_cubit.dart';
import 'package:eazifly_student/presentation/view/subscription_details_view/widgets/imports.dart';

import '../../confirm_payment_view/widgets/helper_methods.dart';

class TransferSectionExampleStepOneWidget extends StatelessWidget {
  const TransferSectionExampleStepOneWidget({
    super.key,
    required this.subscriptionmanagementCubit,
    required this.currentData,
    required this.currency,
  });

  final SubscriptionManagementCubit subscriptionmanagementCubit;
  final dynamic currentData;
  final String currency;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 16.h),
      height: 82.h,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: 12.cr,
        color: MainColors.inputFill,
      ),
      child: Row(
        children: [
          Text(
            "1",
            style: MainTextStyle.boldTextStyle(
              fontSize: 12,
              color: MainColors.onSecondary,
            ),
          ),
          20.pw,
          BlocBuilder(
            bloc: subscriptionmanagementCubit,
            builder: (context, state) {
              if (subscriptionmanagementCubit.getPaymentMethodDetailsLoader) {
                return const Center(child: CircularProgressIndicator());
              }
              if (state is GetProgramPaymentMethodDetailsErrorState) {
                return Center(
                  child: Text(
                    'Error: ${state.errorMessage}',
                    style: MainTextStyle.boldTextStyle(
                      fontSize: 12,
                      color: Colors.red,
                    ),
                  ),
                );
              }

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    getPaymentInstructionText(
                      subscriptionmanagementCubit
                              .getPaymentMethodDetailsEntity
                              ?.data
                              ?.title ??
                          "",
                      (double.tryParse(currentData?.discountPrice ?? '') ??
                              0.0) *
                          (int.tryParse(
                                subscriptionmanagementCubit
                                    .studentNumberController
                                    .text,
                              ) ??
                              0),
                      currency: currency,
                    ),
                    style: MainTextStyle.boldTextStyle(
                      fontSize: 12,
                      color: MainColors.onSecondary,
                    ),
                  ),

                  8.ph,
                  Text(
                    "${subscriptionmanagementCubit.getPaymentMethodDetailsEntity?.data?.payOn}",
                    style: MainTextStyle.boldTextStyle(
                      fontSize: 12,
                      color: MainColors.onSecondary,
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
