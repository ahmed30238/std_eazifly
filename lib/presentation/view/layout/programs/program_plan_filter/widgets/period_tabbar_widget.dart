import 'package:eazifly_student/presentation/controller/program_subscription_plan/programsubscriptionplan_cubit.dart';
import 'package:eazifly_student/presentation/view/subscription_details_view/widgets/imports.dart';

class PeriodTapBarWidget extends StatelessWidget {
  final ProgramSubscriptionPlanCubit cubit;

  const PeriodTapBarWidget({super.key, required this.cubit});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder(
      bloc: cubit,
      builder: (context, state) {
        return SizedBox(
          height: 55.h,
          child: Stack(
            alignment: Alignment.bottomCenter,
            children: [
              cubit.getPlansWithDetailsLoader ||
                      cubit.controller == null ||
                      cubit.staticMadeTabs.isEmpty
                  ? const CircularProgressIndicator.adaptive()
                  : CustomFilledTabBar(
                      margin: EdgeInsets.zero,
                      innerRadius: 12.r,
                      outerRadius: 12.cr,
                      controller: cubit.controller!,
                      onTap: (v) {},
                      tabs: List.generate(cubit.staticMadeTabs.length, (index) {
                        bool isSelected = cubit.controller!.index == index;
                        final key = cubit.staticMadeTabs.keys.elementAt(index);
                        final subscriptionPlan =
                            cubit.staticMadeTabs[key]?.first.subscriptionPlan ??
                            calculateSubscriptionPlan(int.parse(key));

                        return Text(
                          subscriptionPlan,
                          style: MainTextStyle.boldTextStyle(
                            fontSize: 12,
                            color: isSelected
                                ? MainColors.background
                                : MainColors.onPrimary,
                          ),
                        );
                      }),
                    ),
            ],
          ),
        );
      },
    );
  }
}

String calculateSubscriptionPlan(int days) {
  final months = days ~/ 30;
  final years = months ~/ 12;
  final remainingMonths = months % 12;

  if (years > 0 && remainingMonths > 0) {
    return "$years سنة و $remainingMonths شهور";
  } else if (years > 0) {
    return "$years سنة";
  } else {
    return "$months شهور";
  }
}
