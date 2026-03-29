import 'dart:developer';
import 'package:eazifly_student/core/component/no_data_animated_image_widget.dart';
import 'package:eazifly_student/presentation/controller/lecture/lecture_cubit.dart';
import 'package:eazifly_student/presentation/controller/my_programs/myprograms_cubit.dart';
import 'package:eazifly_student/presentation/controller/my_programs/myprograms_state.dart';
import 'package:eazifly_student/presentation/view/layout/my_account/student_management_view/widgets/std_data_item.dart';
import 'package:eazifly_student/presentation/view/layout/my_account/student_management_view/widgets/std_data_item_shimmer.dart';
import 'package:eazifly_student/presentation/view/subscription_details_view/widgets/imports.dart';

class ChildrenModalSheet extends StatelessWidget {
  final int noOfChildren;
  final int programId;
  final MyProgramsCubit cubit;

  const ChildrenModalSheet({
    super.key,
    required this.noOfChildren,
    required this.programId,
    required this.cubit,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: MainColors.background,
        borderRadius: 16.cr,
      ),
      padding: EdgeInsets.all(16.r),
      width: double.infinity,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // ── عنوان عدد الطلاب ──────────────────────────────
          BlocBuilder<MyProgramsCubit, MyProgramsState>(
            builder: (context, state) => Text(
              'انت مشترك في هذا البرنامج ب${cubit.getAssignedChildrenToProgramEntity?.data?.length ?? 0} طالب',
              style: MainTextStyle.boldTextStyle(
                fontSize: 14,
                color: MainColors.onSecondary,
              ),
            ),
          ),
          8.ph,
          Text(
            "اختر الطالب الذي تود عرض بياناته",
            style: MainTextStyle.boldTextStyle(
              fontSize: 12,
              color: MainColors.onSurfaceSecondary,
            ),
          ),
          8.ph,

          // ── قائمة الأطفال ─────────────────────────────────
          BlocBuilder<MyProgramsCubit, MyProgramsState>(
            builder: (context, state) {
              // 1. Loading
              if (cubit.getAssignedChildrenLoader) {
                return const StdDataItemShimmerList();
              }

              // 2. Error
              if (state is GetAssignedChildrenErrorState) {
                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("حدث خطأ: ${state.errorMessage}"),
                    if (state.errorMessage.contains("انتهت صلاحية الجلسة"))
                      const Text("Error"),
                  ],
                );
              }

              // 3. Empty
              final children = cubit.getAssignedChildrenToProgramEntity?.data;
              if (children == null || children.isEmpty) {
                return const NoDataAnimatedImageWidget(
                  message: "لا يوجد أطفال مسجلين",
                );
              }

              // 4. List
              return Expanded(
                child: ListView.separated(
                  physics: const BouncingScrollPhysics(),
                  itemCount: children.length,
                  separatorBuilder: (_, __) => 16.ph,
                  itemBuilder: (context, index) {
                    final child = children[index];

                    final name =
                        "${child.firstName ?? ""} ${child.lastName ?? ""}"
                            .trim();

                    // حالة الاشتراك من status_label الجديد
                    final statusKey = child.statusLabel?.key ?? "";
                    final isActive = statusKey == "active";

                    return StudentDataItem(
                      age: child.age ?? "غير محدد",
                      image: child.image ?? "",
                      hasTrailingIcon: false,
                      name: name.isEmpty ? "بدون اسم" : name,
                      phoneNumber: child.phone ?? "لا يوجد رقم",
                      onChildTap: isActive
                          ? () {
                              cubit.saveUserSubscriptionIdDependingOnUserId(
                                userId: child.id ?? -1,
                                programId: programId,
                              );
                              final read = context.read<LectureCubit>();
                              read.fillUserId(child.id ?? -1);
                              read.changeCurrentUserIndex(index);
                              log("child index is $index");

                              back(context);
                              Future.delayed(
                                const Duration(milliseconds: 100),
                                () {
                                  if (!context.mounted) return;
                                  Navigator.pushNamed(
                                    context,
                                    arguments: {"programId": programId},
                                    RoutePaths.lectureView,
                                  );
                                },
                              );
                            }
                          : () {
                              delightfulToast(
                                message:
                                    "اشتراك ${name.isEmpty ? "الطالب" : name} غير نشط",
                                context: context,
                              );
                              back(context);
                            },
                    );
                  },
                ),
              );
            },
          ),
          CustomLowSizeButton(
            text: "عرض كل الطلاب",
            onTap: () {
              final read = context.read<LectureCubit>();
              final firstChildId =
                  cubit.getAssignedChildrenToProgramEntity?.data?.first.id ?? 0;
              log("firstChildId $firstChildId");
              read.fillUserId(firstChildId);
              back(context);
              Navigator.pushNamed(
                arguments: {"programId": programId},
                context,
                RoutePaths.lectureView,
              );
            },
            height: 35.h,
            btnColor: MainColors.primary,
            textColor: MainColors.background,
            width: 130.w,
          ),
        ],
      ),
    );
  }
}
