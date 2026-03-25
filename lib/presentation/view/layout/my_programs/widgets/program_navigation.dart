import 'package:eazifly_student/domain/entities/my_programs/get_my_programs_entity.dart';
import 'package:eazifly_student/presentation/controller/my_programs/myprograms_cubit.dart';
import 'package:eazifly_student/presentation/view/layout/my_programs/widgets/children_modal_sheet.dart';
import 'package:eazifly_student/presentation/view/subscription_details_view/widgets/imports.dart';

onMyProgramTap({
  required BuildContext context,
  required MyProgramsCubit cubit,
  required MyProgramEntity item,
  required int noOfChildren,
  required int programId,
}) {
  // الداتا الجديدة مفيهاش current_session
  // بنعتمد على subscription_status بدلها
  final String? statusKey = item.subscriptionStatus?.key;

  if (statusKey == "active") {
    _handleNotStartedLecture(
      subscriptionId: item.mainSubscriptionId ?? 0,
      context: context,
      noOfChildren: noOfChildren,
      cubit: cubit,
      programId: programId,
    );
  } else {
    delightfulToast(message: "الاشتراك غير نشط", context: context);
  }
}

void _handleNotStartedLecture({
  required BuildContext context,
  required int noOfChildren,
  required MyProgramsCubit cubit,
  required int subscriptionId,
  required int programId,
}) {
  if (noOfChildren > 0) {
    cubit.saveMainSubscriptionId(subscriptionId: subscriptionId);
    _showChildrenBottomSheet(context, noOfChildren, programId, cubit);
  } else {
    delightfulToast(
      message: "لم تقم بالاشتراك لاي من الطلاب في هذا البرنامج",
      context: context,
    );
    // _navigateToProgramDetails(context, programId: programId);
  }
}

void _showChildrenBottomSheet(
  BuildContext context,
  int noOfChildren,
  int programId,
  MyProgramsCubit cubit,
) {
  showModalSheet(
    isFixedSize: true,
    maxHeight: 500.h,
    minHeight: 500.h,
    context,
    widget: ChildrenModalSheet(
      noOfChildren: noOfChildren,
      programId: programId,
      cubit: cubit,
    ),
  );
}

// دالة للانتقال لتفاصيل البرنامج
// void _navigateToProgramDetails(BuildContext context, {required int programId}) {
//   Navigator.pushNamed(
//     context,
//     RoutePaths.lectureView,
//     arguments: {"programId": programId},
//   );
// }
