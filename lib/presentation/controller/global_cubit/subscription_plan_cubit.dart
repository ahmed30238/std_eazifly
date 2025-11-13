import '../../../domain/entities/filter_plan_entities.dart';
import '../../../domain/entities/get_plans_entities.dart';
import '../../view/subscription_details_view/widgets/imports.dart';

abstract class SubscriptionPlanCubit extends Cubit<dynamic> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  TextEditingController studentNumberController = TextEditingController();
  TextEditingController startDate = TextEditingController();
  TextEditingController couponController = TextEditingController();

  bool getPlansLoader = false;
  int planSubscribeDaysIndex = 0;
  int lessonDurationIndex = 0;

  SubscriptionPlanCubit(super.initialState);

  void getPlans({required int programId});

  void changePlanIndex(int index);

  void changeLessonDurationIndex(int index);

  void updateStartDate(DateTime date);

  void filterPlans({
    required int programId,
    required BuildContext context,
    required String numberOfSessionsPerWeek,
  });

  void checkCopouns({required BuildContext context});

  GetPlansEntity? get getPlansEntity;

  FilterPlansEntity? get filterPlan;
}
