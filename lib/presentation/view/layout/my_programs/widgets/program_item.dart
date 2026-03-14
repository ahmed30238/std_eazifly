import 'package:eazifly_student/core/component/avatar_image.dart';
import 'package:eazifly_student/presentation/view/layout/my_programs/widgets/divider.dart';
import 'package:eazifly_student/presentation/view/subscription_details_view/widgets/imports.dart';

class ProgramItem extends StatelessWidget {
  final VoidCallback onTap;
  final VoidCallback onRejoinTap;
  final String image;
  final String title;
  final String desc;
  final String nextLec;
  final String duration;
  final String status;
  final String? timeDiff;
  final bool isRejoin;

  const ProgramItem({
    super.key,
    required this.onTap,
    required this.onRejoinTap,
    required this.image,
    required this.title,
    required this.desc,
    required this.nextLec,
    required this.duration,
    this.timeDiff,
    required this.status,
    required this.isRejoin,
  });

  @override
  Widget build(BuildContext context) {
    var lang = context.loc!;
    return InkWell(
      onTap: onTap,
      child: Container(
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          borderRadius: 16.cr,
          color: MainColors.inputFill,
        ),
        constraints: BoxConstraints(minHeight: 200.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.all(12.r),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // الصورة
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12.r),
                    child: AvatarImage(
                      width: 80.w,
                      height: 80.h,
                      radius: 12.r,
                      imageUrl: image,
                    ),
                  ),
                  12.pw,
                  // الاسم والوصف
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: MainTextStyle.boldTextStyle(
                            fontSize: 15,
                            color: MainColors.onPrimary,
                          ),
                        ),
                        if (desc.isNotEmpty) ...{
                          6.ph,
                          Text(
                            desc,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: MainTextStyle.mediumTextStyle(
                              fontSize: 12,
                              color: MainColors.onSurfaceSecondary,
                            ),
                          ),
                        },
                        if (status == "started") ...{8.ph, const WavyDivider()},
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Divider(height: 1, thickness: 1, color: MainColors.surfaceVariant),
            4.ph,
            SessionDatesDetails(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              margin: EdgeInsets.symmetric(horizontal: 16.w),
              firstTitle: "عدد الحصص",
              firstSubTitle: nextLec,
              secondTitle: lang.sessionDuration,
              secondSubTitle: duration,
              isBtn: isRejoin,
              thirdSubTitle: timeDiff ?? "",
              onRejoinTap: onRejoinTap,
              thirdTitle: "موعد التجديد",
            ),
            8.ph,
          ],
        ),
      ),
    );
  }
}
