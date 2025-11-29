import 'package:eazifly_student/presentation/controller/group_program_management_controller/grouppackagemanagement_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:eazifly_student/core/theme/colors/main_colors.dart';
import '../../../../core/theme/text_styles.dart/styles.dart';
import '../../../../domain/entities/group_programs/get_program_group_entity.dart';

class ProgramGroupCard extends StatelessWidget {
  final String title;
  final String planTitle;
  final int duration;
  final int sessionsPerWeek;
  final String maxUsers;
  final String status;
  final VoidCallback? onTap;
  final bool isSelected;

  const ProgramGroupCard({
    super.key,
    required this.title,
    required this.planTitle,
    required this.duration,
    required this.sessionsPerWeek,
    required this.maxUsers,
    required this.status,
    this.onTap,
    required this.isSelected,
  });

  Color _getStatusColor() {
    switch (status.toLowerCase()) {
      case 'active':
      case 'نشط':
        return MainColors.success;
      case 'pending':
      case 'قيد الانتظار':
        return MainColors.warning;
      case 'inactive':
      case 'غير نشط':
        return MainColors.error;
      default:
        return MainColors.muted;
    }
  }

  String _getStatusText() {
    switch (status.toLowerCase()) {
      case 'active':
        return 'نشط';
      case 'pending':
        return 'قيد الانتظار';
      case 'inactive':
        return 'غير نشط';
      default:
        return status;
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
        padding: EdgeInsets.all(14.w),
        decoration: BoxDecoration(
          color: isSelected ? MainColors.primaryLight : MainColors.surface2,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: MainColors.borderPrimary, width: 1),
          boxShadow: [
            BoxShadow(
              color: MainColors.onSurface.withValues(alpha: 0.04),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header: Title and Status
            Row(
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: MainTextStyle.boldTextStyle(
                      fontSize: 15,
                      color: MainColors.onSecondary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                SizedBox(width: 8.w),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 10.w,
                    vertical: 4.h,
                  ),
                  decoration: BoxDecoration(
                    color: _getStatusColor().withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(6.r),
                  ),
                  child: Text(
                    _getStatusText(),
                    style: MainTextStyle.mediumTextStyle(
                      fontSize: 11,
                      color: _getStatusColor(),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 10.h),

            // Plan Title
            Row(
              children: [
                Icon(
                  Icons.card_membership_outlined,
                  size: 16.sp,
                  color: MainColors.primary,
                ),
                SizedBox(width: 6.w),
                Expanded(
                  child: Text(
                    planTitle,
                    style: MainTextStyle.mediumTextStyle(
                      fontSize: 13,
                      color: MainColors.primary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            SizedBox(height: 10.h),

            // Details Row
            Row(
              children: [
                // Duration
                _buildInfoChip(
                  icon: Icons.calendar_today_outlined,
                  label: '$duration أسبوع',
                ),
                SizedBox(width: 10.w),

                // Sessions per week
                _buildInfoChip(
                  icon: Icons.event_repeat_outlined,
                  label: '$sessionsPerWeek جلسات/أسبوع',
                ),
                SizedBox(width: 10.w),

                // Max users
                _buildInfoChip(
                  icon: Icons.people_outline,
                  label: '$maxUsers مشترك',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoChip({required IconData icon, required String label}) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 13.sp, color: MainColors.muted),
        SizedBox(width: 4.w),
        Text(
          label,
          style: MainTextStyle.regularTextStyle(
            fontSize: 11,
            color: MainColors.muted,
          ),
        ),
      ],
    );
  }
}

class ProgramGroupsList extends StatelessWidget {
  final GroupPackageManagementCubit cubit;
  final List<GetProgramGroupsDatumEntity> groups;

  const ProgramGroupsList(
      {super.key, required this.groups, required this.cubit});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: groups.length,
      padding: EdgeInsets.symmetric(vertical: 8.h),
      itemBuilder: (context, index) {
        final group = groups[index];
        bool isSelected = index == cubit.selectedGroupIndex;
        return ProgramGroupCard(
          isSelected: isSelected,
          title: group.title ?? 'بدون عنوان',
          planTitle: group.plan?.title ?? 'خطة غير محددة',
          duration: group.plan?.duration ?? 0,
          sessionsPerWeek: group.plan?.numberOfSessionPerWeek ?? 0,
          maxUsers: group.maxUsers ?? '0',
          status: group.status ?? 'inactive',
          onTap: () {
            cubit.changeSelectedGroupIndex(index);
          },
        );
      },
    );
  }
}
