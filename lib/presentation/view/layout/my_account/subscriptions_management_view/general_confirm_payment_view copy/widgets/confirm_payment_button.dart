import 'package:eazifly_student/presentation/controller/my_account_controllers/subscriptionmanagement_cubit.dart';
import 'package:eazifly_student/presentation/view/subscription_details_view/widgets/imports.dart';

class ConfirmPaymentButton extends StatelessWidget {
  const ConfirmPaymentButton({
    super.key,
    required this.subscriptionmanagementCubit,
    required this.isUpgrade,
  });

  final SubscriptionManagementCubit subscriptionmanagementCubit;
  final bool isUpgrade;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder(
      bloc: subscriptionmanagementCubit,
      builder: (context, state) => CustomElevatedButton(
        text: "إتمام الدفع",
        width: 343.w,
        onPressed: subscriptionmanagementCubit.renewSubscriptionLoader
            ? () {}
            : () async {
                if (subscriptionmanagementCubit.renewOrderImage == null &&
                    subscriptionmanagementCubit.upgradeOrderImage == null) {
                  delightfulToast(
                    message: "يجب رفع صورة التحويل",
                    context: context,
                  );
                } else {
                  if (isUpgrade) {
                    await subscriptionmanagementCubit.upgradeOrder(
                      context: context,
                      programId: subscriptionmanagementCubit.programId,
                    );
                  } else {
                    await subscriptionmanagementCubit.renewSubscription(
                      programId: subscriptionmanagementCubit.programId,
                      context: context,
                    );
                  }
                }
              },
        color: MainColors.primary,
        radius: 16.r,
        child: subscriptionmanagementCubit.renewSubscriptionLoader
            ? const CircularProgressIndicator.adaptive()
            : null,
      ),
    );
  }
}
