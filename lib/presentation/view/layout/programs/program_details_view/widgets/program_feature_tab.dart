import 'package:eazifly_student/domain/entities/get_programs_entities.dart';
import 'package:eazifly_student/presentation/view/subscription_details_view/widgets/imports.dart';
import 'package:flutter_html/flutter_html.dart';

class ProgramFeatureTab extends StatelessWidget {
  final GetProgramsProgramEntity programEntity;
  const ProgramFeatureTab({super.key, required this.programEntity});

  @override
  Widget build(BuildContext context) {
    if (programEntity.advantages == null) {
      return Center(
        child: Text(
          "لا مزايا متاحة",
          style: MainTextStyle.boldTextStyle(fontSize: 12),
        ),
      );
    }
    return Html(data: programEntity.advantages ?? "");
  }
}
