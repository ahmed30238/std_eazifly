import '../../subscription_details_view/widgets/imports.dart';

onSuccessTap({
  required BuildContext context,
  required String programId,
  required String orderId,
}) {
  Navigator.pushNamed(
    arguments: {"orderId": orderId, "programId": programId}, // orderId

    context,
    RoutePaths.groupPackageManagement,
  );
}
