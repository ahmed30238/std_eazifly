import 'package:eazifly_student/presentation/controller/group_program_management_controller/grouppackagemanagement_cubit.dart';
import 'package:eazifly_student/presentation/view/set_appointments_view/widgets/screen_tabbar.dart';
import 'package:eazifly_student/presentation/view/set_appointments_view/widgets/screen_tabbar_view.dart';
import 'package:eazifly_student/presentation/view/set_appointments_view/widgets/student_list.dart';
import 'package:eazifly_student/presentation/view/subscription_details_view/widgets/imports.dart';

class ChosenLecturer extends StatefulWidget {
  final int orderProgramId;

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
              Text(
                lang.studentSchedules,
                style: MainTextStyle.boldTextStyle(fontSize: 12),
              ),
              8.ph,
              const ScreenTabBar(),
              ScreenTabbarView(programId: widget.orderProgramId),
            ],
          ),
        ),
        32.ph,
      ],
    );
  }
}
