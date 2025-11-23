import 'dart:io';

import 'package:eazifly_student/core/component/avatar_image.dart';
import 'package:eazifly_student/presentation/controller/lecture/lecture_cubit.dart';
import 'package:eazifly_student/presentation/view/subscription_details_view/widgets/imports.dart';

import 'assignment_helper_methods.dart';


Widget buildAttachments(
    List<String> attachments, {
      required LectureCubit cubit,
      required String title,
    }) {
  if (attachments.isEmpty || attachments.first.isEmpty) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "لا توجد مرفقات",
          style: MainTextStyle.regularTextStyle(
            fontSize: 12,
            color: MainColors.onSurfaceSecondary,
          ),
        ),
        8.ph,
      ],
    );
  }

  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      SizedBox(
        height: 120.h,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          itemCount: attachments.length,
          separatorBuilder: (_, __) => 8.pw,
          itemBuilder: (context, index) {
            final file = attachments[index];
            final isPdf = file.toLowerCase().endsWith('.pdf');
            final isImage = [
              '.jpg',
              '.jpeg',
              '.png',
              '.gif',
            ].any((ext) => file.toLowerCase().endsWith(ext));

            return GestureDetector(
              onTap: () => handleAttachmentTap(
                fileUrl: file,
                cubit: cubit,
                context: context,
                fileType: isPdf ? "pdf" : "image",
                title: title,
              ),
              child: Stack(
                alignment: Alignment.topRight,
                children: [
                  Container(
                    width: 110.w,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8.r),
                      color: MainColors.surfaceVariant,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 4.r,
                          offset: Offset(0, 2.h),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        if (isPdf) ...[
                          Icon(
                            Icons.picture_as_pdf,
                            size: 40.sp,
                            color: Colors.red,
                          ),
                          4.ph,
                          Text(
                            "ملف PDF",
                            style: MainTextStyle.regularTextStyle(fontSize: 10),
                          ),
                        ] else if (isImage) ...[
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8.r),
                            child: AvatarImage(
                              imageFile: File(file),
                              width: 100.w,
                              height: 80.h,
                            ),
                          ),
                        ] else ...[
                          Icon(
                            Icons.insert_drive_file,
                            size: 40.sp,
                            color: Colors.blue,
                          ),
                          4.ph,
                          Text(
                            "ملف",
                            style: MainTextStyle.regularTextStyle(fontSize: 10),
                          ),
                        ],
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 4.w),
                          child: Text(
                            file.split('/').last,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: MainTextStyle.regularTextStyle(
                              fontSize: 10,
                              color: MainColors.onSurfaceSecondary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  // أيقونة الحذف المعدلة
                  Positioned(
                    top: 4.h,
                    right: 4.w,
                    child: GestureDetector(
                      onTap: () {
                        // كود حذف المرفق هنا
                        cubit.removeAttachedFile(index);
                      },
                      child: Container(
                        padding: EdgeInsets.all(4.r),
                        decoration: BoxDecoration(
                          color: Colors.red.withValues(alpha: 0.9),
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black26,
                              blurRadius: 2.r,
                              offset: Offset(0, 1.h),
                            ),
                          ],
                        ),
                        child: Icon(
                          Icons.close,
                          size: 16.sp,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
      8.ph,
    ],
  );
}