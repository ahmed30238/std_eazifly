import 'package:eazifly_student/presentation/controller/lecture/lecture_cubit.dart';
import 'package:eazifly_student/presentation/view/lecture/widgets/lecure_tabbar.dart';
import 'package:eazifly_student/presentation/view/subscription_details_view/widgets/imports.dart';

Widget buildTabBarWithLoading(LectureCubit cubit) {
  return LectureTabBar(cubit: cubit, onTabTap: (index) {});
}
