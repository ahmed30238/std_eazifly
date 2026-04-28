import 'package:eazifly_student/presentation/view/subscription_details_view/widgets/imports.dart';

enum PlanPageEnum { selectPlan, filterPlan }

extension PlanPageExtension on PlanPageEnum {
  static PlanPageEnum? fromString(String value) {
    return switch (value) {
      "filter_plan" => PlanPageEnum.filterPlan,
      "select_plan" => PlanPageEnum.selectPlan,
      _ => null,
    };
  }

  String get route {
    return switch (this) {
      PlanPageEnum.filterPlan => RoutePaths.programSubscriptionPlan,
      PlanPageEnum.selectPlan => RoutePaths.programPlanSelection,
    };
  }
}
