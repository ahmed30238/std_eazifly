import 'package:eazifly_student/presentation/view/layout/my_programs/selection_of_educational_courses_view/widgets/dummy_data.dart';
import 'package:eazifly_student/presentation/view/subscription_details_view/widgets/imports.dart';

Future<dynamic> lectureAppBarModalSheet(BuildContext context, int programId) {
  return showModalSheet(
    isFixedSize: true,
    minHeight: 200.h,
    maxHeight: 200.h,
    context,
    widget: CustomBottomSheetDesign(
      widget: ListView(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        children: [
          24.ph,
          ...List.generate(
            titles.length,
            (index) => InkWell(
              onTap: () {
                back(context);
                Navigator.pushNamed(
                  arguments: index == 0 ? programId : null,
                  context,
                  paths[index],
                );
              },
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 12.h),
                margin: EdgeInsets.symmetric(horizontal: 16.h),
                height: 45.h,
                child: Text(
                  titles[index],
                  style: MainTextStyle.boldTextStyle(fontSize: 12),
                ),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
