import '../../../../controller/lecture/lecture_cubit.dart';
import '../../corrcected_assignment_details_view/widgets/question_an_sol_container.dart';
import 'package:flutter/material.dart';

void handleAttachmentTap({
  required String fileUrl,
  required LectureCubit cubit,
  required BuildContext context,
  required String fileType,
  required String title,
}) {
  if (fileUrl.toLowerCase().endsWith('.pdf')) {
    cubit.openFile(
      fileUrl: fileUrl,
      fileType: fileType,
      context: context,
      title: title,
    );
  } else {
    showFullScreenImage(context, fileUrl);
  }
}
