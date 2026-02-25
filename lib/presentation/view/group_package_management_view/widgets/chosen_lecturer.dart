import 'dart:developer';

import 'package:eazifly_student/core/component/custom_drop_down.dart';
import 'package:eazifly_student/core/component/shimmer_widget.dart';
import 'package:eazifly_student/presentation/controller/group_program_management_controller/grouppackagemanagement_cubit.dart';
import 'package:eazifly_student/presentation/view/group_package_management_view/widgets/program_group_card.dart';
import 'package:eazifly_student/presentation/view/lecture/cancel_session_view/widgets/texted_checkbox_loader.dart';
import 'package:eazifly_student/presentation/view/set_appointments_view/widgets/screen_tabbar.dart';
import 'package:eazifly_student/presentation/view/set_appointments_view/widgets/screen_tabbar_view.dart';
import 'package:eazifly_student/presentation/view/set_appointments_view/widgets/student_list.dart';
import 'package:eazifly_student/presentation/view/subscription_details_view/widgets/imports.dart';

import '../../../../core/enums/week_days.dart';
import '../../layout/my_programs/change_lecturer_view/widgets/bottom_sheet_day_controller.dart';

class ChosenLecturer extends StatefulWidget {
  final int orderProgramId;

  // final GrouppackagemanagementCubit grouppackagemanagementCubit;

  const ChosenLecturer({super.key, required this.orderProgramId});

  @override
  State<ChosenLecturer> createState() => _ChosenLecturerState();
}

class _ChosenLecturerState extends State<ChosenLecturer>
    with TickerProviderStateMixin {
  late GroupPackageManagementCubit cubit;

  @override
  void initState() {
    cubit = context.read<GroupPackageManagementCubit>();
    super.initState();
    cubit.initTabBarController(this);
    cubit.initFixedDateTabBarController(this);
    int programId =
        int.tryParse(
          cubit.getOrderDetailsEntity?.data?.programIds?.keys.first ?? "0",
        ) ??
        0; // TODO: change it from first key to the requested program in case of there were multiple programs
    cubit.getProgramContent(programId: programId);
    if (cubit.isGroupProgram(programId.toString())) {
      cubit.getProgramGroups();
    }
  }
  @override
  void dispose() {
    cubit.filterProgramGroupsDay.clear();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var lang = context.loc!;
    return Column(
      children: [
        Expanded(
          child: ListView(
            physics: const BouncingScrollPhysics(),
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            children: [
              // 24.ph,
              SizedBox(
                height: 20.h,
                child: Text(
                  lang.students,
                  style: MainTextStyle.boldTextStyle(fontSize: 12),
                ),
              ),
              12.ph,
              const StudentsList(),

              32.ph,
              if (!cubit.isGroupProgram(widget.orderProgramId.toString())) ...{
                BlocBuilder(
                  bloc: cubit,
                  builder: (context, state) => cubit.getProgramContentLoader
                      ? const TextedCheckboxLoader()
                      : Row(
                          children: [
                            Text(
                              "الهدف",
                              style: MainTextStyle.boldTextStyle(fontSize: 12),
                            ),
                            8.pw,
                            Expanded(
                              child: CustomizedDropdownWidget(
                                validator: (val) =>
                                    val == null ? "من فضلك اختر الهدف" : null,
                                hintText: "الهدف",
                                items: cubit.getProgramContentEntity?.data
                                    ?.map(
                                      (e) => DropdownMenuItem(
                                        value: e.id,
                                        child: Text(e.title ?? ""),
                                      ),
                                    )
                                    .toList(),
                                onChanged: (val) {
                                  cubit.onGoalChanged(val ?? 0);
                                  log("$val");
                                },
                              ),
                            ),
                          ],
                        ),
                ),
                32.ph,
                Text(
                  lang.studentSchedules,
                  style: MainTextStyle.boldTextStyle(fontSize: 12),
                ),
                8.ph,
                //! tab bar
                const ScreenTabBar(),
                //! tab bar view
                ScreenTabbarView(programId: widget.orderProgramId),
              } else ...[
                Text(
                  "قم بتحديد المجموعات حسب يوم محدد",
                  style: MainTextStyle.boldTextStyle(fontSize: 12),
                ),
                8.ph,
                GestureDetector(
                  onTap: () {
                    showModalSheet(
                      isFixedSize: true,
                      minHeight: 400.h,
                      maxHeight: 401.h,
                      context,
                      widget: BlocProvider.value(
                        value: cubit,
                        child: CustomBottomSheetDesign(
                          radius: 16.r,
                          widget: Column(
                            children: [
                              24.ph,
                              ...List.generate(
                                7,
                                (index) => BottomSheetDayContainer(
                                  onTap: () {
                                    cubit.changeFilteringProgramGroupsDay(
                                      WeekDaysEnum.values[index].requestValue,
                                    );

                                    back(context);
                                  },
                                  day: WeekDaysEnum.values[index].title,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                  child: CustomTextFormField(
                    absorbing: true,
                    hintText: "اختر اليوم المناسب",
                    controller: cubit.filterProgramGroupsDay,
                  ),
                ),
                12.ph,
                BlocBuilder<
                  GroupPackageManagementCubit,
                  GroupPackageManagementState
                >(
                  builder: (context, state) {
                    if (cubit.getProgramGroupsLoader) {
                      return SizedBox(height: 200.h, child: const ShimmerWidget());
                    }
                    if (cubit.getProgramGroupsEntity?.data?.isEmpty == true) {
                      return Container(
                        height: 200.h,
                        decoration: BoxDecoration(
                          borderRadius: 16.cr,
                          border: BoxBorder.all(
                            color: MainColors.primary,
                            width: 1.w,
                          ),
                        ),
                        child: Center(
                          child: Text(
                            "لا توجد مجموعات",
                            style: MainTextStyle.boldTextStyle(fontSize: 14),
                          ),
                        ),
                      );
                    }
                    return Container(
                      height: 200.h,
                      decoration: BoxDecoration(
                        borderRadius: 16.cr,
                        border: BoxBorder.all(
                          color: MainColors.primary,
                          width: 1.w,
                        ),
                      ),
                      child: cubit.filteredGroups.isEmpty
                          ? Center(
                              child: Text(
                                "لا توجد مجموعات لهذا اليوم",
                                style: MainTextStyle.boldTextStyle(
                                  fontSize: 14,
                                ),
                              ),
                            )
                          : ProgramGroupsList(
                              groups: cubit.filteredGroups,
                              cubit: cubit,
                            ),
                    );
                  },
                ),
                16.ph,
                BlocBuilder(
                  bloc: cubit,
                  builder: (context, state) => CustomElevatedButton(
                    text: "إضافة طالب للبرنامج",
                    color: MainColors.primary,
                    height: 48.h,
                    width: 343.w,
                    radius: 16.r,
                    onPressed: cubit.createMeetingSessionsLoader
                        ? null
                        : () {
                            cubit.createMeetingSessions(context);
                          },
                    child: cubit.createMeetingSessionsLoader
                        ? const CircularProgressIndicator.adaptive()
                        : null,
                  ),
                ),
              ],
            ],
          ),
        ),
        32.ph,
      ],
    );

    // Column(
    //   children: [
    //     Column(
    //       crossAxisAlignment: CrossAxisAlignment.start,
    //       children: [
    //         Padding(
    //           padding: EdgeInsets.symmetric(horizontal: 16.w),
    //           child: Row(
    //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
    //             children: [
    //               Text(
    //                 "مواعيد البرامج",
    //                 style: MainTextStyle.boldTextStyle(
    //                   fontSize: 12,
    //                 ),
    //               ),
    //             ],
    //           ),
    //         ),
    //         4.ph,
    //         // Padding(
    //         //   padding: EdgeInsets.symmetric(horizontal: 16.w),
    //         //   child: Row(
    //         //     children: [
    //         //       SvgPicture.asset(
    //         //         Assets.iconsBulb,
    //         //       ),
    //         //       Text(
    //         //         "أضغط علي اسم البرنامج لإختيار الموعد المناسب لكل طالب علي حدا",
    //         //         style: MainTextStyle.mediumTextStyle(
    //         //           fontSize: 11,
    //         //           color: MainColors.checkBoxBorderGray,
    //         //         ),
    //         //       ),
    //         //     ],
    //         //   ),
    //         // ),
    //       ],
    //     ),
    //     16.ph,

    //   ],
    // );
  }
}
