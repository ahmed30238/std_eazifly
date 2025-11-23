import 'dart:io';

import 'package:eazifly_student/core/component/voice_message_widget.dart';
import 'package:eazifly_student/presentation/controller/lecture/lecture_cubit.dart';
import 'package:eazifly_student/presentation/view/subscription_details_view/widgets/imports.dart';

import 'build_attachment_widget.dart';

class AssignmentItemContainer extends StatelessWidget {
  final String question;
  final List<String> attachments;

  const AssignmentItemContainer({
    super.key,
    required this.question,
    required this.attachments,
  });

  @override
  Widget build(BuildContext context) {
    var cubit = context.read<LectureCubit>();
    return Container(
      height: 450.h,
      width: double.infinity,
      color: MainColors.inputFill,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            13.5.ph,
            Text(
              "نص التسليم",
              style: MainTextStyle.boldTextStyle(
                fontSize: 12,
                color: MainColors.primary,
              ),
            ),
            9.5.ph,
            Container(
              padding: EdgeInsets.all(12.r),
              height: 45.h,
              child: Text(
                question,
                style: MainTextStyle.mediumTextStyle(fontSize: 14),
              ),
            ),
            const Spacer(),
            Text(
              "مرفقات الطالب",
              style: MainTextStyle.mediumTextStyle(fontSize: 12),
            ),
            8.ph,
            buildAttachments(attachments, cubit: cubit, title: question),
            16.ph,
            Text(
              "الإجابة",
              style: MainTextStyle.boldTextStyle(
                fontSize: 12,
                color: MainColors.borderPrimary,
              ),
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                GestureDetector(
                  onTap: () {
                    if (cubit.isRecording) {
                      cubit.stopRecording();
                    } else {
                      cubit.startRecording();
                    }
                  },
                  child: SvgPicture.asset(
                    Assets.iconsMicrophone,
                    colorFilter: ColorFilter.mode(
                      cubit.isRecording ? Colors.red : Colors.grey,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
                8.pw,
                Material(
                  elevation: 1,
                  child: SizedBox(
                    height: 44.h,
                    width: 263.w,
                    child: CustomTextFormField(
                      vPadding: 0,
                      borderRadius: 0.cr,
                      borderColor: MainColors.background,
                      validator: customValidation,
                      hintText: "   أدخل الإجابة هنا............",
                      controller: cubit.assignmentAnswerController,
                      filledColor: MainColors.background,
                    ),
                  ),
                ),
                8.pw,
                GestureDetector(
                  onTap: () => cubit.pickFile(),
                  child: SvgPicture.asset(Assets.iconsGallery),
                ),
              ],
            ),
            16.ph,
            if (cubit.recordPath.isNotEmpty &&
                File(cubit.recordPath).existsSync()) ...{
              Row(
                children: [
                  Expanded(
                    child: VoiceMessageWidget(audioUrl: cubit.recordPath),
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete, color: MainColors.error),
                    onPressed: () {
                      cubit.deleteRecording();
                    },
                    tooltip: 'حذف التسجيل',
                  ),
                ],
              ),
            },
            16.ph,
          ],
        ),
      ),
    );
  }
}
