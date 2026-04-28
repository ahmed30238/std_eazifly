import 'package:eazifly_student/core/component/avatar_image.dart';
import 'package:eazifly_student/core/theme/colors/main_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfileImageWidget extends StatelessWidget {
  final bool? isEditable;
  final double? width;
  final double? height;
  final double? borderWidth;
  final Color? borderColor;
  final String image;
  final VoidCallback? onTap;

  final VoidCallback onEditTap;
  const ProfileImageWidget({
    super.key,
    this.isEditable = true,
    this.height,
    required this.image,
    this.borderColor,
    this.borderWidth,
    this.width,

    required this.onEditTap,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.loose,
      children: [
        Align(
          alignment: Alignment.bottomCenter,
          child: GestureDetector(
            onTap: onTap,
            child: AvatarImage(
              imageUrl: image,
              shape: BoxShape.circle,

              height: height ?? 100.h,
              width: width ?? 100.w,
            ),
          ),
        ),
        if (isEditable!) ...{
          Positioned(
            bottom: 0,
            right: 127.w,
            child: InkWell(
              onTap: onEditTap,
              child: CircleAvatar(
                backgroundColor: MainColors.primary,
                radius: 15.r,
                child: Icon(
                  Icons.edit_calendar_rounded,
                  size: 20.r,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        },
      ],
    );
  }
}
