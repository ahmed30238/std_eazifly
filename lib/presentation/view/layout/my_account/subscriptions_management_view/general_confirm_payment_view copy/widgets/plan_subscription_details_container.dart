import 'package:eazifly_student/presentation/controller/my_account_controllers/subscriptionmanagement_cubit.dart';
import 'package:eazifly_student/presentation/view/subscription_details_view/widgets/imports.dart';

import '../../../../library/payment/library_confirm_payment_view.dart';

class PlanSubscriptionDetailsContainer extends StatelessWidget {
  const PlanSubscriptionDetailsContainer({
    super.key,
    required this.currentData,
    required this.subscriptionManagementCubit,
    required this.values,
    required this.isUpgrade,
  });

  final dynamic currentData;
  final SubscriptionManagementCubit subscriptionManagementCubit;
  final List<String> values;
  final bool isUpgrade;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12.r),
      width: double.infinity,
      height: 402.h,
      decoration: BoxDecoration(
        borderRadius: 12.cr,
        color: MainColors.inputFill,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            currentData?.program ?? "",
            style: MainTextStyle.boldTextStyle(fontSize: 14),
          ),
          12.ph,
          ProgramDetailsItem(
            title: programDetailsTitles[0],
            value: "${currentData?.subscripeDays} يوم",
          ),
          ProgramDetailsItem(
            title: programDetailsTitles[1],
            value:
                "${currentData?.duration} ${(int.tryParse(currentData?.duration ?? "0") ?? 0) < 30 ? "ساعة" : "دقيقة"}",
          ),
          ProgramDetailsItem(
            title: programDetailsTitles[2],
            value: isUpgrade
                ? "${subscriptionManagementCubit.studentNumberController.text} طالب"
                : "${subscriptionManagementCubit.studentNumber} طالب",
          ),
          ProgramDetailsItem(
            title: programDetailsTitles[3],
            value: "${currentData?.numberOfSessionPerWeek} حصص",
          ),
          ProgramDetailsItem(
            title: programDetailsTitles[4],
            value: isUpgrade ? subscriptionManagementCubit.startDate.text : "",
          ),
          3.ph,
          CustomHorizontalDivider(color: MainColors.surfaceVariant),
          ...List.generate(
            3,
            (index) => ProgramDetailsItem(
              title: cashDetailsTitles[index],
              value: values[index],
              textStyle: index == 2
                  ? MainTextStyle.boldTextStyle(
                      fontSize: 15,
                      color: MainColors.primary,
                    )
                  : null,
            ),
          ),
          4.ph,
        ],
      ),
    );
  }
}
