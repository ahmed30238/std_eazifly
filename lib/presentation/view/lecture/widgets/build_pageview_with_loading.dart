import 'package:eazifly_student/presentation/controller/lecture/lecture_cubit.dart';
import 'package:eazifly_student/presentation/view/subscription_details_view/widgets/imports.dart';

Widget buildPageViewWithLoading(LectureCubit cubit) {
  return Expanded(child: cubit.screens[cubit.controller.index]);
}
