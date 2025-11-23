import 'package:eazifly_student/presentation/controller/lecture/lecture_cubit.dart';
import 'package:eazifly_student/presentation/view/lecture/assignments_details_view/widgets/assignment_item_container.dart';
import 'package:eazifly_student/presentation/view/subscription_details_view/widgets/imports.dart';

class AssignmentDetailsView extends StatefulWidget {
  final int assignmentId;
  final String assignmentTitle;

  const AssignmentDetailsView({
    super.key,
    required this.assignmentId,
    required this.assignmentTitle,
  });

  @override
  State<AssignmentDetailsView> createState() => _AssignmentDetailsViewState();
}

class _AssignmentDetailsViewState extends State<AssignmentDetailsView> {
  late LectureCubit cubit;

  @override
  void initState() {
    cubit = context.read<LectureCubit>();

    cubit.initializeRecordVars();
    super.initState();
    cubit.getAssignmentDetails(assignmentId: widget.assignmentId);
  }

  @override
  Widget build(BuildContext context) {
    // var lang = context.loc!;
    return Scaffold(
      appBar: CustomAppBar(
        context,
        mainTitle: widget.assignmentTitle,
        leadingText: "الاختبارات",
        isCenterTitle: true,
      ),
      body: ListView(
        children: [
          16.ph,
          BlocBuilder(
            bloc: cubit,
            builder: (context, state) {
              var assignmentDetails = cubit.getAssignmentDetailsEntity?.data;
              return StudentStats(
                horizontalPadding: 0,
                titleText: const [
                  "تاريخ التسليم",
                  "درجة التسليم",
                  "حالة التسليم",
                ],
                downSideWidgets: [
                  Text(
                    assignmentDetails?.createdAt.toString().substring(0, 10) ??
                        "",
                    style: MainTextStyle.boldTextStyle(
                      fontSize: 12,
                      color: MainColors.onSecondary,
                    ),
                  ),
                  Text(
                    "${assignmentDetails?.mark ?? "0"} / ...",
                    style: MainTextStyle.boldTextStyle(
                      fontSize: 12,
                      color: MainColors.onSecondary,
                    ),
                  ),
                  TextedContainer(
                    width: 81.w,
                    text: "جاري التسليم",
                    containerColor: MainColors.onTertiary,
                    textColor: MainColors.tertiary,
                  ),
                ],
              );
            },
          ),
          12.ph,
          BlocBuilder(
            bloc: cubit,
            builder: (context, state) {
              var assignmentDetails = cubit.getAssignmentDetailsEntity?.data;
              return AssignmentItemContainer(
                question: assignmentDetails?.title ?? "",
                attachments: [cubit.selectedFile?.path ?? ""],
              );
            },
          ),
          // const Spacer(),
          48.ph,
          BlocBuilder(
            bloc: cubit,
            builder: (context, state) {
              return CustomElevatedButton(
                text: "تسليم الإجابات",
                width: 343.w,
                color: MainColors.primary,
                radius: 16.r,
                onPressed: cubit.postAssignmentLoader
                    ? null
                    : () {
                        cubit.postAssignment(
                          sessionAssignmentId: widget.assignmentId.toString(),
                          context: context,
                        );
                      },
                child: cubit.postAssignmentLoader
                    ? const CircularProgressIndicator.adaptive()
                    : null,
              );
            },
          ).center(),
          32.ph,
        ],
      ),
    );
  }
}
