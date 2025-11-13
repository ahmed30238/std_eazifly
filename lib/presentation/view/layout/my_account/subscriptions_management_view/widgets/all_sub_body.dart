import 'dart:developer';
import 'package:eazifly_student/presentation/controller/my_account_controllers/subscriptionmanagement_cubit.dart';
import 'package:eazifly_student/presentation/view/layout/my_account/subscriptions_management_view/widgets/all_body_list_item_widget.dart';
import 'package:eazifly_student/presentation/view/subscription_details_view/widgets/imports.dart';

class AllSubBody extends StatelessWidget {
  const AllSubBody({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = SubscriptionManagementCubit.get(context);
    final lang = context.loc!;
    return BlocBuilder(
      bloc: cubit,
      builder: (context, state) {
        if (cubit.getProgramSubscriptionLoader ||
            cubit.getLibrarySubscriptionLoader) {
          return const Center(child: CircularProgressIndicator());
        }

        List<Widget> allSubscriptions = [];

        if (cubit.getProgramSubscriptionEntity?.data?.isNotEmpty ?? false) {
          allSubscriptions.addAll(
            List.generate(cubit.getProgramSubscriptionEntity?.data?.length ?? 0, (
              index,
            ) {
              final subscription =
                  cubit.getProgramSubscriptionEntity!.data![index];

              var daysToExpire =
                  subscription.expireDate
                      ?.difference(DateTime.now())
                      .inDays
                      .toString() ??
                  "0";

              var totalDays =
                  int.tryParse(subscription.plan?.subscripeDays ?? "0") ?? 0;
              var remainingDays = int.tryParse(daysToExpire) ?? 0;

              double progressPercent = 0.0;
              if (totalDays > 0) {
                var consumedDays = totalDays - remainingDays;
                progressPercent = (consumedDays / totalDays).clamp(0.0, 1.0);
              }

              log(
                "Total days: $totalDays, Remaining days: $remainingDays, Progress: $progressPercent",
              );

              return AllBodyListItemWidget(
                onTap: () {
                  cubit.fillProgramStudentNumber(
                    int.tryParse(subscription.studentNumber ?? "-1") ?? -1,
                  );
                  cubit.fillProgramId(subscription.programId ?? -1);
                  Future.delayed(const Duration(milliseconds: 100), () {
                    if (!context.mounted) return;
                    Navigator.pushNamed(
                      context,
                      RoutePaths.subscriptionPackageDetails,
                      arguments: {
                        "cubit": cubit,
                        "planId": subscription.plan?.id,
                        "mainId": subscription.mainSubscriptionId,
                      },
                    );
                  });
                },
                currency: subscription.plan?.currency ?? "ج.م",
                courseTitle: subscription.program ?? "اشتراك البرنامج",
                inProgress: true,
                daysLeft: remainingDays.toString(),
                expireDate: subscription.expireDate.toString().substring(0, 10),
                noOfStudents: subscription.studentNumber?.toString() ?? "0",
                onRenewTap: () {
                  Navigator.pushNamed(
                    context,
                    RoutePaths.subscriptionPackageDetails,
                    arguments: {
                      "cubit": cubit,
                      "planId": subscription.plan?.id,
                      "mainId": subscription.mainSubscriptionId,
                    },
                  );
                },
                progressPercent: progressPercent,
                subscriptionPrice: subscription.price?.toString() ?? "0",
              );
            }),
          );
        }

        if (cubit.getLibrarySubscriptionEntity?.data != null) {
          final librarySubscription = cubit.getLibrarySubscriptionEntity!.data!;
          allSubscriptions.add(
            AllBodyListItemWidget(
              onTap: () {
                Navigator.pushNamed(
                  arguments: {"cubit": cubit, "planId": 1, "mainId": -1},
                  context,
                  RoutePaths.subscriptionPackageDetails,
                );
              },
              currency: "ج.م",
              // TODO:
              courseTitle: librarySubscription.plan?.title ?? "اشتراك المكتبة",
              inProgress: false,
              daysLeft: librarySubscription.expireDate != null
                  ? librarySubscription.expireDate!
                        .difference(DateTime.now())
                        .inDays
                        .toString()
                  : "0",
              expireDate: formatDate(
                librarySubscription.expireDate ?? DateTime.now(),
              ).substring(0, 10),
              noOfStudents: "جميع الطلاب",
              onRenewTap: () {},
              progressPercent: .45,
              subscriptionPrice:
                  librarySubscription.plan?.price?.toString() ?? "0",
            ),
          );
        }

        if (allSubscriptions.isEmpty) {
          return Padding(
            padding: EdgeInsets.only(top: 300.h),
            child: Center(child: Text(lang.noSubscriptions)),
          );
        }

        return ListView.separated(
          padding: EdgeInsets.symmetric(horizontal: 15.w),
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) => allSubscriptions[index],
          separatorBuilder: (context, index) => 10.ph,
          itemCount: allSubscriptions.length,
        );
      },
    );
  }
}
