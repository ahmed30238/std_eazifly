import 'dart:developer';

import 'package:eazifly_student/presentation/controller/lecture/lecture_cubit.dart';
import 'package:eazifly_student/presentation/controller/my_programs/myprograms_cubit.dart';
import 'package:eazifly_student/presentation/view/layout/my_account/student_management_view/lecture_history_view/widgets/lecture_history_details.dart';
import 'package:eazifly_student/presentation/view/layout/my_account/student_management_view/lecture_history_view/widgets/program_details_card.dart';
import 'package:eazifly_student/presentation/view/subscription_details_view/widgets/imports.dart';

class LectureHistoryView extends StatefulWidget {
  const LectureHistoryView({super.key});

  @override
  State<LectureHistoryView> createState() => _LectureHistoryViewState();
}

class _LectureHistoryViewState extends State<LectureHistoryView> {
  late int programId;
  late LectureCubit lectureCubit;
  late MyProgramsCubit myProgramsCubit;

  @override
  void initState() {
    lectureCubit = context.read<LectureCubit>();
    myProgramsCubit = context.read<MyProgramsCubit>();

    programId = lectureCubit.currentProgramId;
    log("program id is $programId");

    // myProgramsCubit.getAssignedChildrenToProgram(programId: programId);
    // lectureCubit.getProgramSessions(
    //   programId: programId,
    //   userId: lectureCubit.userId,
    // );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var lang = context.loc!;
    return Scaffold(
      appBar: CustomAppBar(
        context,
        mainTitle: "تاريخ المحاضرات",
        leadingText: lang.back,
        isCenterTitle: true,
      ),
      body: ListView(
        physics: const BouncingScrollPhysics(),
        children: [
          16.ph,
          // Program Details Container with Loading State
          ProgramDetailsCard(
            myProgramsCubit: myProgramsCubit,
            lectureCubit: lectureCubit,
          ),

          16.ph,
          // Sessions Container with Loading State
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            width: double.infinity,
            constraints: BoxConstraints(minHeight: 198.h),
            decoration: BoxDecoration(color: MainColors.inputFill),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                16.ph,
                Text(
                  "تاريخ المحاضرات",
                  style: MainTextStyle.boldTextStyle(fontSize: 14),
                ),
                12.ph,
                BlocBuilder(
                  bloc: lectureCubit,
                  builder: (context, state) {
                    var sessions = lectureCubit.getProgramSessionsEntity?.data;
                    bool isLoadingSessions =
                        lectureCubit.getProgramSessionsLoader ||
                        lectureCubit.getProgramSessionsEntity?.data == null;

                    if (isLoadingSessions) {
                      return SizedBox(
                        height: 200.h,
                        child: const Center(
                          child: CircularProgressIndicator.adaptive(),
                        ),
                      );
                    }

                    if (sessions == null || sessions.isEmpty) {
                      return SizedBox(
                        height: 150.h,
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.event_note,
                                size: 48.sp,
                                color: MainColors.onSurfaceSecondary,
                              ),
                              16.ph,
                              Text(
                                "لا توجد محاضرات متاحة",
                                style: MainTextStyle.boldTextStyle(
                                  fontSize: 14,
                                  color: MainColors.onSurfaceSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }

                    return SizedBox(
                      height: sessions.length * 155.h,
                      child: ListView.separated(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemBuilder: (context, index) {
                          var session = sessions[index];
                          return LectureHistoryDetails(
                            sessionId: session.id ?? 0,
                            cubit: lectureCubit,
                            title: session.programTitle ?? "",
                            sessionDate:
                                session.sessionDatetime
                                    ?.toIso8601String()
                                    .substring(0, 10) ??
                                "",
                            sessionDuration: session.duration ?? "",
                            sessionTime:
                                "${session.sessionTime?.substring(0, 5)} الي ${session.sessionTimeTo?.substring(0, 5)}",
                            status: session.status?.label ?? "",
                          );
                        },
                        separatorBuilder: (context, index) => 8.ph,
                        itemCount: sessions.length,
                      ),
                    );
                  },
                ),
                16.ph,
              ],
            ),
          ),
        ],
      ),
    );
  }
}
