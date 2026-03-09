import 'package:eazifly_student/presentation/view/lecture/widgets/lecture_stats_row.dart';
import 'package:eazifly_student/presentation/view/subscription_details_view/widgets/imports.dart';

class LectureLink extends StatelessWidget {
  final MainAxisAlignment? linkAlignment;
  final double? width;
  final LectureStatesEnum? state;
  final VoidCallback onLinkTap;
  final int programId;

  const LectureLink({
    super.key,
    this.width,
    this.linkAlignment,
    this.state = LectureStatesEnum.pending,
    required this.onLinkTap,
    required this.programId,
  });

  @override
  Widget build(BuildContext context) {
    final bool isFinished = state == LectureStatesEnum.finished;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      width: width ?? 127.w,
      decoration: BoxDecoration(
        color: MainColors.inputFill,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // زرار دخول المحاضرة
          CustomElevatedButton(
            text: "دخول",
            onPressed: isFinished ? null : onLinkTap,
            height: 36.h,
            width: null,
            radius: 32.r,
            color: isFinished
                ? MainColors.onSurfaceSecondary
                : MainColors.primary,
            textSize: 13,
          ),

          8.pw,

          // زرار إلغاء المحاضرة
          CustomMaterialButton(
            text: "الغاء المحاضرة",
            onPressed: () {
              Navigator.pushNamed(
                context,
                RoutePaths.cancelSession,
                arguments: programId,
              );
            },
            height: 36.h,
            radius: 32.r,
            color: MainColors.surface,
            borderColor: MainColors.primary,
            textColor: MainColors.primary,
            textSize: 13,
          ),
        ],
      ),
    );
  }
}