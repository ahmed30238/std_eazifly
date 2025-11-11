import 'package:eazifly_student/presentation/controller/lecture/lecture_cubit.dart';
import 'package:eazifly_student/presentation/controller/my_programs/myprograms_cubit.dart';
import 'package:eazifly_student/presentation/view/subscription_details_view/widgets/imports.dart';
import '../../../../../../controller/my_programs/myprograms_state.dart';

class ProgramDetailsCard extends StatelessWidget {
  final MyProgramsCubit myProgramsCubit;
  final LectureCubit lectureCubit;

  const ProgramDetailsCard({
    super.key,
    required this.myProgramsCubit,
    required this.lectureCubit,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MyProgramsCubit, MyProgramsState>(
      bloc: myProgramsCubit,
      builder: (context, state) {
        final isLoading = _isLoadingProgramDetails();

        return Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          height: 74.h,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: 12.cr,
            color: MainColors.inputFill,
          ),
          child: isLoading
              ? const Center(child: CircularProgressIndicator.adaptive())
              : _buildProgramContent(context),
        );
      },
    );
  }

  bool _isLoadingProgramDetails() {
    return myProgramsCubit.getAssignedChildrenLoader ||
        myProgramsCubit.getAssignedChildrenToProgramEntity?.data == null;
  }

  Widget _buildProgramContent(BuildContext context) {
    return Row(children: [_buildProgramTitle(), 20.pw, _buildExpirationDate()]);
  }

  Widget _buildProgramTitle() {
    final programTitle = lectureCubit.showProgramDetailsEntity?.data?.title;

    return Expanded(
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 12.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "إسم البرنامج",
              style: MainTextStyle.boldTextStyle(
                fontSize: 11,
                color: MainColors.onSurfaceSecondary,
              ),
            ),
            10.5.ph,
            Text(
              programTitle ?? "لا يوجد عنوان",
              style: MainTextStyle.boldTextStyle(
                fontSize: 12,
                color: MainColors.onSecondary,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildExpirationDate() {
    return BlocBuilder<MyProgramsCubit, MyProgramsState>(
      bloc: myProgramsCubit,
      builder: (context, state) {
        final expireDate = _getExpireDate();

        return Padding(
          padding: EdgeInsets.symmetric(vertical: 13.5.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "موعد تجديد الإشتراك",
                style: MainTextStyle.boldTextStyle(
                  fontSize: 11,
                  color: MainColors.onSurfaceSecondary,
                ),
              ),
              4.ph,
              TextedContainer(
                width: 85.w,
                height: 26.h,
                text: _formatExpireDate(expireDate),
                containerColor: MainColors.onError,
                textColor: MainColors.error,
              ),
            ],
          ),
        );
      },
    );
  }

  String? _getExpireDate() {
    try {
      final currentIndex = lectureCubit.currentUserIndex;
      final assignedChildren =
          myProgramsCubit.getAssignedChildrenToProgramEntity?.data;

      if (assignedChildren == null ||
          currentIndex >= assignedChildren.length ||
          currentIndex < 0) {
        return null;
      }

      return assignedChildren[currentIndex].expireDate?.toString();
    } catch (e) {
      return null;
    }
  }

  String _formatExpireDate(String? expireDate) {
    if (expireDate == null || expireDate.isEmpty) {
      return "غير محدد";
    }

    try {
      if (expireDate.length >= 10) {
        return expireDate.substring(0, 10);
      }
      return expireDate;
    } catch (e) {
      return "غير محدد";
    }
  }
}
