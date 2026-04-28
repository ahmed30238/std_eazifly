import 'dart:developer';

import 'package:eazifly_student/core/base_usecase/base_usecase.dart';
import 'package:eazifly_student/core/enums/week_days.dart';
import 'package:eazifly_student/data/models/change_instructor/change_instructor_tojson.dart';
import 'package:eazifly_student/data/models/find_instructor/request_to_find_instructor_tojson.dart';
import 'package:eazifly_student/data/models/order_and_subscribe/assign_appointments/get_instructors_tojson.dart';
import 'package:eazifly_student/domain/entities/change_instructor/change_instructor_entity.dart';
import 'package:eazifly_student/domain/entities/change_instructor/get_change_instructor_reasons_entity.dart';
import 'package:eazifly_student/domain/entities/change_instructor/get_remaining_program_sessions_entity.dart';
import 'package:eazifly_student/domain/entities/change_instructor/get_user_subscription_data_entity.dart';
import 'package:eazifly_student/domain/entities/find_instructor/request_to_find_instructor_entity.dart';
import 'package:eazifly_student/domain/entities/get_instructors_entity.dart';
import 'package:eazifly_student/domain/use_cases/change_instructor_usecase.dart';
import 'package:eazifly_student/domain/use_cases/get_change_instructor_reasons.dart';
import 'package:eazifly_student/domain/use_cases/get_instructors_usecase.dart';
import 'package:eazifly_student/domain/use_cases/get_remaining_program_sessions_usecase.dart';
import 'package:eazifly_student/domain/use_cases/get_user_subscription_data_usecase.dart';
import 'package:eazifly_student/domain/use_cases/request_to_find_instructor_usecase.dart';
import 'package:eazifly_student/presentation/controller/change_lecturer_controller/changelecturer_state.dart';
import 'package:eazifly_student/presentation/controller/lecture/lecture_cubit.dart';
import 'package:eazifly_student/presentation/view/layout/my_programs/change_lecturer_view/widgets/change_lecturer_reason_body.dart';
import 'package:eazifly_student/presentation/view/layout/my_programs/change_lecturer_view/widgets/choose_dates_type_body.dart';
import 'package:eazifly_student/presentation/view/layout/my_programs/change_lecturer_view/widgets/choose_proper_lecturer.dart';
import 'package:eazifly_student/presentation/view/layout/my_programs/change_lecturer_view/widgets/repeat_week_session_to_change_instructor.dart';
import 'package:eazifly_student/presentation/view/layout/my_programs/change_lecturer_view/widgets/specify_all_session_dates_change_instructor.dart';
import 'package:eazifly_student/presentation/view/layout/my_programs/change_lecturer_view/widgets/specify_new_dates_body.dart';
import 'package:eazifly_student/presentation/view/subscription_details_view/widgets/imports.dart'
    hide InitTabBarControllerState;

import '../../../data/models/order_and_subscribe/assign_appointments/add_weekly_appointments_tojson.dart';

class ChangelecturerCubit extends Cubit<ChangelecturerState> {
  ChangelecturerCubit({
    required this.getRemainingProgramSessionsUsecase,
    required this.getUserSubscriptionDataUsecase,
    required this.changeInstructorUsecase,
    required this.getInstructorsUsecase,
    required this.getChangeInstructorReasonsUsecase,
    required this.requestToFindInstructorUsecase,
  }) : super(ChangelecturerInitial());

  static ChangelecturerCubit get(context) => BlocProvider.of(context);

  Future<void> getInstructors(BuildContext context, int subscriptionId) async {
    log("started");
    getInstructorsLoader = true;
    emit(GetInstructorsLoadingState());

    List<AppointmentData> appointments = [];

    if (sameDates) {
      log("same start");
      final data = getRemainingProgramSessionsEntity?.data ?? [];
      for (var session in data) {
        if (session.start != null) {
          String dayName = _getDayName(session.start!.weekday);

          String time =
              '${session.start!.hour.toString().padLeft(2, '0')}:${session.start!.minute.toString().padLeft(2, '0')}';
          appointments.add(AppointmentData(day: dayName, time: time));
        }
      }
      log("same end");
    } else if (newDates) {
      log("new dates");
      for (var session in specifiedDates) {
        log("entering loop");
        if (session.start != null) {
          log("entering condition");
          String dayName = _getDayName(session.start!.weekday);
          String time =
              '${session.start!.hour.toString().padLeft(2, '0')}:${session.start!.minute.toString().padLeft(2, '0')}';
          appointments.add(AppointmentData(day: dayName, time: time));
        }
        log("quit condition");
      }
      log("quit loop");
    }
    log("appointment are ${appointments.first.time}");

    if (appointments.isEmpty) {
      getInstructorsLoader = false;
      log("لا توجد مواعيد محددة");
      emit(GetInstructorsErrorState("لا توجد مواعيد محددة"));
      return;
    }
    log("1");

    log("2");

    final result = await getInstructorsUsecase.call(
      parameter: GetInstructorsParameters(
        data: GetInstructorsTojson(
          programId: context.read<LectureCubit>().currentProgramId,
          userId: selectedStudentId,
          subscriptionId: subscriptionId,

          appointments: appointments,
        ),
      ),
    );

    result.fold(
      (failure) {
        getInstructorsLoader = false;
        emit(GetInstructorsErrorState(failure.message));
      },
      (data) {
        getInstructorsLoader = false;
        getInstructorsEntity = data;
        emit(GetInstructorsSuccessState());
      },
    );
  }

  String _getDayName(int weekday) {
    switch (weekday) {
      case 3:
        return 'monday';
      case 4:
        return 'tuesday';
      case 5:
        return 'wednesday';
      case 6:
        return 'thursday';
      case 7:
        return 'friday';
      case 1:
        return 'saturday';
      case 2:
        return 'sunday';
      default:
        return '';
    }
  }

  void createWeeklyAppointments() {
    specifiedDates.clear();

    int numberOfSessionsPerWeek =
        int.tryParse(
          getUserSubscriptionDataEntity?.data?.numberOfSessionPerWeek ?? "0",
        ) ??
        0;

    int totalSessions =
        getUserSubscriptionDataEntity?.data?.numberOfSessions ?? 0;

    DateTime now = DateTime.now();

    int sessionCount = 0;
    int weekOffset = 0;

    while (sessionCount < totalSessions) {
      for (
        int i = 0;
        i < numberOfSessionsPerWeek && sessionCount < totalSessions;
        i++
      ) {
        if (i < dayController.length && i < selectedTimesOfDay.length) {
          String selectedDayName = dayController[i].text;
          TimeOfDay? selectedTime = selectedTimesOfDay[i];

          if (selectedDayName.isNotEmpty && selectedTime != null) {
            int selectedDayIndex = WeekDaysEnum.values.indexWhere(
              (day) => day.title == selectedDayName,
            );

            if (selectedDayIndex != -1) {
              DateTime targetWeekStart = now.add(
                Duration(days: weekOffset * 7),
              );

              int daysDifference =
                  (selectedDayIndex + 1) - targetWeekStart.weekday;
              if (daysDifference < 0) {
                daysDifference += 7;
              }

              DateTime sessionDate = targetWeekStart.add(
                Duration(days: daysDifference),
              );

              int correctedMinute = _getCorrectedMinutes(selectedTime.minute);

              DateTime startDateTime = DateTime(
                sessionDate.year,
                sessionDate.month,
                sessionDate.day,
                selectedTime.hour,
                correctedMinute,
              );

              DateTime endDateTime = _calculateEndTime(startDateTime);

              specifiedDates.add(
                GetRemainigProgramSessionsDatumEntity(
                  id:
                      (getRemainingProgramSessionsEntity != null &&
                          getRemainingProgramSessionsEntity?.data != null &&
                          getRemainingProgramSessionsEntity!.data!.isNotEmpty)
                      ? getRemainingProgramSessionsEntity?.data![i].id ?? -1
                      : -1,
                  start: startDateTime,
                  end: endDateTime,
                ),
              );

              sessionCount++;
            }
          }
        }
      }
      weekOffset++;
    }

    log("Weekly appointments created: ${specifiedDates.length} sessions");
    log(
      "Weekly appointments: ${specifiedDates.map((e) => '${_formatDateTime(e.start ?? DateTime.now())} - ${_formatDateTime(e.end ?? DateTime.now())}').toList()}",
    );
  }

  void specifyAllDatesAppointments() {
    specifiedDates.clear();

    int numberOfSessions =
        getUserSubscriptionDataEntity?.data?.numberOfSessions ?? 0;

    for (int i = 0; i < numberOfSessions; i++) {
      if (i < specifyAlldayController.length &&
          i < selectedFromTimes.length &&
          i < selectedToTimes.length &&
          specifyAlldayController[i].text.isNotEmpty &&
          selectedFromTimes[i] != null &&
          selectedToTimes[i] != null) {
        String selectedDay = specifyAlldayController[i].text;

        DateTime now = DateTime.now();

        int selectedDayIndex = WeekDaysEnum.values.indexWhere(
          (day) => day.title == selectedDay,
        );

        if (selectedDayIndex != -1) {
          int daysDifference = (selectedDayIndex + 1) - now.weekday;
          if (daysDifference <= 0) {
            daysDifference += 7;
          }

          DateTime targetDate = now.add(Duration(days: daysDifference));

          int correctedFromMinute = _getCorrectedMinutes(
            selectedFromTimes[i]!.minute,
          );
          int correctedToMinute = _getCorrectedMinutes(
            selectedToTimes[i]!.minute,
          );

          DateTime startDateTime = DateTime(
            targetDate.year,
            targetDate.month,
            targetDate.day,
            selectedFromTimes[i]!.hour,
            correctedFromMinute,
          );

          DateTime endDateTime = DateTime(
            targetDate.year,
            targetDate.month,
            targetDate.day,
            selectedToTimes[i]!.hour,
            correctedToMinute,
          );

          if (endDateTime.isBefore(startDateTime) ||
              endDateTime.isAtSameMomentAs(startDateTime)) {
            endDateTime = _calculateEndTime(startDateTime);
          }

          specifiedDates.add(
            GetRemainigProgramSessionsDatumEntity(
              start: startDateTime,
              end: endDateTime,
            ),
          );
        }
      }
    }

    log("Specified dates filled: ${specifiedDates.length} appointments");
    log(
      "Specified dates content: ${specifiedDates.map((e) => '${_formatDateTime(e.start ?? DateTime.now())} - ${_formatDateTime(e.end ?? DateTime.now())}').toList()}",
    );
  }

  int _getCorrectedMinutes(int originalMinutes) {
    if (originalMinutes <= 7) {
      return 0;
    } else if (originalMinutes <= 22) {
      return 15;
    } else if (originalMinutes <= 37) {
      return 30;
    } else if (originalMinutes <= 52) {
      return 45;
    } else {
      return 0;
    }
  }

  DateTime _calculateEndTime(DateTime startTime) {
    DateTime endTime = startTime.add(const Duration(hours: 1));

    int correctedMinute = _getCorrectedMinutes(endTime.minute);

    return DateTime(
      endTime.year,
      endTime.month,
      endTime.day,
      endTime.hour,
      correctedMinute,
    );
  }

  String _formatDateTime(DateTime dateTime) {
    String day = dateTime.day.toString().padLeft(2, '0');
    String month = dateTime.month.toString().padLeft(2, '0');
    String year = dateTime.year.toString();
    String hour = dateTime.hour.toString().padLeft(2, '0');
    String minute = dateTime.minute.toString().padLeft(2, '0');

    return '$day/$month/$year $hour:$minute';
  }

  void changeSelectedTime(
    TimeOfDay timeOfDay,
    int sessionIndex,
    BuildContext context,
  ) {
    int correctedMinute = _getCorrectedMinutes(timeOfDay.minute);
    int correctedHour = timeOfDay.hour;

    if (timeOfDay.minute > 52) {
      correctedHour = (correctedHour + 1) % 24;
      correctedMinute = 0;
    }

    TimeOfDay correctedTime = TimeOfDay(
      hour: correctedHour,
      minute: correctedMinute,
    );

    selectedTimesOfDay[sessionIndex] = correctedTime;

    final hour = correctedTime.hourOfPeriod == 0
        ? 12
        : correctedTime.hourOfPeriod;
    final minute = correctedTime.minute.toString().padLeft(2, '0');
    final period = correctedTime.period == DayPeriod.am ? 'ص' : 'م';
    selectedTimes[sessionIndex] = '$hour:$minute $period';

    if (sessionIndex < hoursControllers.length) {
      hoursControllers[sessionIndex].text = selectedTimes[sessionIndex];
    }

    emit(ChangeSelectedTimeState());
    checkAndCallAddWeeklyAppointments(context);
  }

  void changeSelectedFromTime(
    BuildContext context,
    TimeOfDay timeOfDay,
    int sessionIndex,
  ) {
    int correctedMinute = _getCorrectedMinutes(timeOfDay.minute);
    int correctedHour = timeOfDay.hour;

    if (timeOfDay.minute > 52) {
      correctedHour = (correctedHour + 1) % 24;
      correctedMinute = 0;
    }

    TimeOfDay correctedTime = TimeOfDay(
      hour: correctedHour,
      minute: correctedMinute,
    );

    selectedFromTimes[sessionIndex] = correctedTime;

    final hour = correctedTime.hourOfPeriod == 0
        ? 12
        : correctedTime.hourOfPeriod;
    final minute = correctedTime.minute.toString().padLeft(2, '0');
    final period = correctedTime.period == DayPeriod.am ? 'ص' : 'م';
    selectedFromTimesDisplay[sessionIndex] = '$hour:$minute $period';

    if (sessionIndex < fromControllers.length) {
      fromControllers[sessionIndex].text =
          selectedFromTimesDisplay[sessionIndex];
    }

    emit(ChangeSelectedFromTimeState());
    checkAndCallSpecifyAllDatesAppointments(context);
  }

  void changeSelectedToTime(
    BuildContext context,
    TimeOfDay timeOfDay,
    int sessionIndex,
  ) {
    int correctedMinute = _getCorrectedMinutes(timeOfDay.minute);
    int correctedHour = timeOfDay.hour;

    if (timeOfDay.minute > 52) {
      correctedHour = (correctedHour + 1) % 24;
      correctedMinute = 0;
    }

    TimeOfDay correctedTime = TimeOfDay(
      hour: correctedHour,
      minute: correctedMinute,
    );

    selectedToTimes[sessionIndex] = correctedTime;

    final hour = correctedTime.hourOfPeriod == 0
        ? 12
        : correctedTime.hourOfPeriod;
    final minute = correctedTime.minute.toString().padLeft(2, '0');
    final period = correctedTime.period == DayPeriod.am ? 'ص' : 'م';
    selectedToTimesDisplay[sessionIndex] = '$hour:$minute $period';

    if (sessionIndex < toControllers.length) {
      toControllers[sessionIndex].text = selectedToTimesDisplay[sessionIndex];
    }

    emit(ChangeSelectedToTimeState());
    checkAndCallSpecifyAllDatesAppointments(context);
  }

  Future<void> showCorrectedTimePicker(
    BuildContext context,
    int sessionIndex,
    String timeType,
  ) async {
    TimeOfDay initialTime;
    switch (timeType) {
      case 'session':
        initialTime = selectedTimesOfDay[sessionIndex] ?? TimeOfDay.now();
        break;
      case 'from':
        initialTime = selectedFromTimes[sessionIndex] ?? TimeOfDay.now();
        break;
      case 'to':
        initialTime = selectedToTimes[sessionIndex] ?? TimeOfDay.now();
        break;
      default:
        initialTime = TimeOfDay.now();
    }

    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: initialTime,
      builder: (BuildContext context, Widget? child) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: false),
          child: child!,
        );
      },
      helpText: 'اختر وقت صحيح (أرباع الساعة)',
    );

    if (picked != null) {
      if (!context.mounted) return;

      switch (timeType) {
        case 'session':
          changeSelectedTime(picked, sessionIndex, context);
          break;
        case 'from':
          changeSelectedFromTime(context, picked, sessionIndex);
          break;
        case 'to':
          changeSelectedToTime(context, picked, sessionIndex);
          break;
      }
    }
  }

  List<TimeOfDay> getSuggestedTimes() {
    List<TimeOfDay> suggestedTimes = [];

    for (int hour = 6; hour <= 23; hour++) {
      for (int minute in [0, 15, 30, 45]) {
        suggestedTimes.add(TimeOfDay(hour: hour, minute: minute));
      }
    }

    return suggestedTimes;
  }

  Future<void> changeInstructor({
    required BuildContext context,
    required int userSubscriptionId,
  }) async {
    changeInstructorLoader = true;
    emit(ChangeInstructorLoadingState());

    List<GetRemainigProgramSessionsDatumEntity> sessionsToSend = [];

    if (sameDates) {
      sessionsToSend = getRemainingProgramSessionsEntity?.data ?? [];
    } else if (newDates) {
      sessionsToSend = specifiedDates;
    }

    if (sessionsToSend.isEmpty) {
      changeInstructorLoader = false;
      emit(
        ChangeInstructorErrorState(
          errorMessage: "لا توجد مواعيد محددة لتغيير المحاضر",
        ),
      );
      delightfulToast(
        message: "لا يوجد مواعيد محددة لتغيير المحاضر",
        context: context,
      );
      return;
    }
    int instructorId = getInstructorsEntity!.data!.isNotEmpty
        ? (getInstructorsEntity?.data?[selectedLecturerIndex].id ?? -1)
        : -1;
    if (instructorId == -1) {
      delightfulToast(message: "لم يتم اختيار معلم محدد", context: context);
      changeInstructorLoader = false;
      emit(ChangeInstructorErrorState(errorMessage: "لم يتم اختيار معلم محدد"));
      return;
    }
    log("is new dates $newDates");

    List<AppointmentData> appointments = sessionsToSend
        .where((session) => session.start != null)
        .map(
          (session) => AppointmentData(
            day: _getDayName(session.start!.weekday),
            time:
                '${session.start!.hour.toString().padLeft(2, '0')}:${session.start!.minute.toString().padLeft(2, '0')}',
          ),
        )
        .toList();

    final result = await changeInstructorUsecase.call(
      parameter: ChangeInstructorParameters(
        isNewDate: newDates,
        data: ChangeInstructorTojson(
          reasonToChangeInstructorIds: getSelectedReasonIds(),
          instructorId: instructorId,
          userSubscriptionId: userSubscriptionId,
          appointments: appointments,
        ),
      ),
    );

    result.fold(
      (failure) {
        changeInstructorLoader = false;
        emit(ChangeInstructorErrorState(errorMessage: failure.message));
        delightfulToast(message: failure.message, context: context);
      },
      (data) {
        changeInstructorLoader = false;
        changeInstructorEntity = data;
        Navigator.pushReplacementNamed(
          context,
          RoutePaths.lectureView,
          arguments: {
            "programId": context.read<LectureCubit>().currentProgramId,
          },
        );
        emit(ChangeInstructorSuccessState());
        delightfulToast(message: "تم تغيير المعلم بجاح", context: context);
      },
    );
  }

  List<int> getSelectedReasonIds() {
    List<int> selectedReasons = [];
    for (int i = 0; i < changeLecturerReason.length; i++) {
      if (changeLecturerReason[i] == true) {
        selectedReasons.add(i + 1);
      }
    }
    return selectedReasons.isEmpty ? [1] : selectedReasons;
  }

  void incrementBodyIndex({
    required BuildContext context,
    required int subscriptionId,
  }) async {
    if (bodyIndex < bodies.length - 1) {
      if (sameDates) {
        try {
          await getRemainingProgramSessions(
            programId: context.read<LectureCubit>().currentProgramId,
            userId: selectedStudentId,
          );
          log("here");
          if (!context.mounted) return;

          await getInstructors(context, subscriptionId);
          bodyIndex += 2;
          linearIndicatorPercent += .5;
        } catch (e) {
          log('Error in incrementBodyIndex (sameDates): $e');
          return;
        }
      } else if (newDates) {
        try {
          log("getting");
          await getInstructors(context, subscriptionId);
          log("got");
          bodyIndex++;
          linearIndicatorPercent += .25;
        } catch (e) {
          log('Error in incrementBodyIndex (newDates): $e');
          return;
        }
      } else {
        bodyIndex++;
        linearIndicatorPercent += .25;
      }
    }
    emit(IncrementBodyIndexState());
  }

  void checkAndCallAddWeeklyAppointments(BuildContext context) async {
    bool allSessionsComplete = true;

    for (int i = 0; i < dayController.length; i++) {
      if (dayController[i].text.isEmpty ||
          i >= selectedTimesOfDay.length ||
          selectedTimesOfDay[i] == null) {
        allSessionsComplete = false;
        break;
      }
    }

    if (allSessionsComplete) {
      createWeeklyAppointments();
      await getRemainingProgramSessions(
        programId: context.read<LectureCubit>().currentProgramId,
        userId: selectedStudentId,
      );
    }
  }

  void checkAndCallSpecifyAllDatesAppointments(BuildContext context) async {
    bool allSessionsComplete = true;
    int numberOfSessions =
        getUserSubscriptionDataEntity?.data?.numberOfSessions ?? 0;

    for (int i = 0; i < numberOfSessions; i++) {
      if (i >= specifyAlldayController.length ||
          specifyAlldayController[i].text.isEmpty) {
        allSessionsComplete = false;
        break;
      }

      if (i >= selectedFromTimes.length || selectedFromTimes[i] == null) {
        allSessionsComplete = false;
        break;
      }

      if (i >= selectedToTimes.length || selectedToTimes[i] == null) {
        allSessionsComplete = false;
        break;
      }
    }

    if (allSessionsComplete && numberOfSessions > 0) {
      specifyAllDatesAppointments();

      log("All sessions completed - specifyAllDatesAppointments called");
    }
  }

  List<bool> changeLecturerReason = [];

  bool noChosenReason() {
    bool allFalse = changeLecturerReason.every((element) => element == false);
    return allFalse;
  }

  bool noDateTypeChosen() {
    if (newDates || sameDates) {
      return false;
    } else {
      return true;
    }
  }

  final GlobalKey<FormState> repeatedFormKey = GlobalKey<FormState>();
  final GlobalKey<FormState> specifiedFormKey = GlobalKey<FormState>();

  List<TextEditingController> dayController = [];

  changeSpecifiedDay(String day, int sessionIndex) {
    dayController[sessionIndex].text = day;
    emit(ChangeSpecifiedDayState());
  }

  final List<String> tabs = ["مواعيد ثابتة", 'مواعيد مرنة'];
  int tapbarIndex = 0;

  void changeTapbarIndex(int index) {
    tapbarIndex = index;
    emit(ChangeTapBarIndexState());
  }

  TabController? controller;

  void initTabBarController(TickerProvider vsync) {
    controller = TabController(length: tabs.length, vsync: vsync);
    controller?.addListener(() {
      if (controller!.indexIsChanging) {
        controller?.animateTo(
          controller!.index,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeIn,
        );
      }
      emit(InitTabBarControllerState());
    });
  }

  TabController? fixedDateController;

  void initFixedDateTabBarController(TickerProvider vsync) {
    fixedDateController = TabController(length: tabs.length, vsync: vsync);
    fixedDateController?.addListener(() {
      if (fixedDateController!.indexIsChanging) {
        fixedDateController?.animateTo(
          fixedDateController!.index,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeIn,
        );
      }
      emit(InitFixedTabBarControllerState());
    });
  }

  List<Widget> subTabbarBody({required BuildContext context}) {
    return [
      const RepeatWeekSessionToChangeInstructor(),
      const SpecifyAllSessionDatesChangeInstructor(),
    ];
  }

  List<TextEditingController> hoursControllers = [];
  List<TextEditingController> fromControllers = [];
  List<TextEditingController> toControllers = [];

  List<TextEditingController> specifyAlldayController = [];

  int selectedLecturerIndex = -1;

  changeLecturerIndex(int index) {
    selectedLecturerIndex = index;
    emit(ChangeLecturerIndexState());
  }

  initChangeLecturerSessionReasons() {
    if (getChangeInstructorReasonsEntity?.data != null) {
      changeLecturerReason = List.filled(
        getChangeInstructorReasonsEntity!.data!.length,
        false,
      );
    }
  }

  void chooseLecturerReasons(int index, bool value) {
    changeLecturerReason[index] = value;
    int reasonId = getChangeInstructorReasonsEntity?.data?[index].id ?? -1;
    if (value) {
      if (!selectedReasonsIds.contains(reasonId)) {
        selectedReasonsIds.add(reasonId);
      }
    } else {
      selectedReasonsIds.remove(reasonId);
    }
    log("$selectedReasonsIds");
    emit(ChooseChangeLecturerReasonState());
  }

  List<int> selectedReasonsIds = [];

  int bodyIndex = 0;
  double linearIndicatorPercent = .25;

  void decrementBodyIndex(BuildContext context) {
    if (bodyIndex > 0) {
      if (sameDates && bodyIndex >= 2) {
        bodyIndex -= 2;
        linearIndicatorPercent -= .5;
      } else if (newDates || (!sameDates && !newDates)) {
        bodyIndex--;
        linearIndicatorPercent -= .25;
      } else {
        bodyIndex--;
        linearIndicatorPercent -= .25;
      }
    } else {
      back(context);
    }
    emit(DecrementBodyIndexState());
  }

  bool sameDates = false;
  bool newDates = false;

  void toggleSameDates() {
    sameDates = !sameDates;
    newDates = false;
    emit(ToggleTimeTypeState());
  }

  void toggleNewDates() {
    newDates = !newDates;
    sameDates = false;
    emit(ToggleTimeTypeState());
  }

  List<Widget> bodies = [
    const ChangeLecturerReasonBody(),
    const ChooseDatesTypeBody(),
    const SpecifyNewDatesBody(),
    const ChooseProperLecturerBody(),
  ];

  String specifiedDay = "";

  int selectedStudent = -1;
  int selectedStudentId = -1;

  void changeSelectedStudent(int val, int userId) {
    log("before $selectedStudent");
    selectedStudent = val;
    selectedStudentId = userId;
    log("after $selectedStudent");
    log("user id $selectedStudentId");
    emit(ChangeSelectedStdentState());
  }

  bool changeInstructorLoader = false;
  ChangeInstructorEntity? changeInstructorEntity;
  ChangeInstructorUsecase changeInstructorUsecase;

  bool getUserSubscriptionDataLoader = false;
  GetUserSubscriptionDataEntity? getUserSubscriptionDataEntity;
  GetUserSubscriptionDataUsecase getUserSubscriptionDataUsecase;

  bool getRemainingProgramSessionsLoader = false;
  GetRemainingProgramSessionsEntity? getRemainingProgramSessionsEntity;
  GetRemainingProgramSessionsUsecase getRemainingProgramSessionsUsecase;

  Future<void> getUserSubscriptionData({
    required int programId,
    required int userId,
  }) async {
    getUserSubscriptionDataLoader = true;
    emit(GetUserSubscriptionDataLoadingState());

    final result = await getUserSubscriptionDataUsecase.call(
      parameter: GetUserSubscriptionDataParameters(
        programId: programId,
        userId: userId,
      ),
    );

    result.fold(
      (failure) {
        getUserSubscriptionDataLoader = false;
        emit(GetUserSubscriptionDataErrorState(errorMessage: failure.message));
      },
      (data) {
        getUserSubscriptionDataLoader = false;
        getUserSubscriptionDataEntity = data;

        int numberOfSessionsPerWeek =
            int.tryParse(
              getUserSubscriptionDataEntity?.data?.numberOfSessionPerWeek ??
                  "0",
            ) ??
            0;
        int numberOfSessions =
            getUserSubscriptionDataEntity?.data?.numberOfSessions ?? 0;

        for (var controller in dayController) {
          controller.dispose();
        }
        for (var controller in specifyAlldayController) {
          controller.dispose();
        }
        for (var controller in hoursControllers) {
          controller.dispose();
        }
        for (var controller in fromControllers) {
          controller.dispose();
        }
        for (var controller in toControllers) {
          controller.dispose();
        }

        dayController.clear();
        specifyAlldayController.clear();
        hoursControllers.clear();
        fromControllers.clear();
        toControllers.clear();

        for (int i = 0; i < numberOfSessionsPerWeek; i++) {
          dayController.add(TextEditingController());
          hoursControllers.add(TextEditingController());
        }
        for (int i = 0; i < numberOfSessions; i++) {
          specifyAlldayController.add(TextEditingController());
          fromControllers.add(TextEditingController());
          toControllers.add(TextEditingController());
        }

        initializeSessionTimes(numberOfSessionsPerWeek);
        initializeFromTimes(numberOfSessions);
        initializeToTimes(numberOfSessions);

        emit(GetUserSubscriptionDataSuccessState());
      },
    );
  }

  List<TimeOfDay?> selectedToTimes = [];
  List<String> selectedToTimesDisplay = [];
  List<TimeOfDay?> selectedFromTimes = [];
  List<String> selectedFromTimesDisplay = [];
  List<TimeOfDay?> selectedTimesOfDay = [];
  List<String> selectedTimes = [];

  void initializeToTimes(int numberOfSessions) {
    selectedToTimes = List.filled(numberOfSessions, null);
    selectedToTimesDisplay = List.filled(numberOfSessions, "24 ساعة");
  }

  void initializeFromTimes(int numberOfSessions) {
    selectedFromTimes = List.filled(numberOfSessions, null);
    selectedFromTimesDisplay = List.filled(numberOfSessions, "24 ساعة");
  }

  List<GetRemainigProgramSessionsDatumEntity> specifiedDates = [];

  Future<void> showTimePickerDialog(
    BuildContext context,
    int sessionIndex,
  ) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: selectedTimesOfDay[sessionIndex] ?? TimeOfDay.now(),
      builder: (BuildContext context, Widget? child) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: false),
          child: child!,
        );
      },
    );

    if (picked != null) {
      if (!context.mounted) return;

      changeSelectedTime(picked, sessionIndex, context);
    }
  }

  void initializeSessionTimes(int numberOfSessions) {
    selectedTimesOfDay = List.filled(numberOfSessions, null);
    selectedTimes = List.filled(numberOfSessions, "24 ساعة");
  }

  changeSpecifiedAllDay(BuildContext context, String day, int sessionIndex) {
    if (sessionIndex < specifyAlldayController.length) {
      specifyAlldayController[sessionIndex].text = day;
      emit(ChangeSpecifiedDayState());

      checkAndCallSpecifyAllDatesAppointments(context);
    }
  }

  Future<void> showFromTimePickerDialog(
    BuildContext context,
    int sessionIndex,
  ) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: selectedFromTimes[sessionIndex] ?? TimeOfDay.now(),
      builder: (BuildContext context, Widget? child) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: false),
          child: child!,
        );
      },
    );

    if (picked != null) {
      if (!context.mounted) return;

      changeSelectedFromTime(context, picked, sessionIndex);
    }
  }

  Future<void> showToTimePickerDialog(
    BuildContext context,
    int sessionIndex,
  ) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: selectedToTimes[sessionIndex] ?? TimeOfDay.now(),
      builder: (BuildContext context, Widget? child) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: false),
          child: child!,
        );
      },
    );

    if (picked != null) {
      if (!context.mounted) return;

      changeSelectedToTime(context, picked, sessionIndex);
    }
  }

  List<bool> chosenDays = [];
  int limit = 3;

  void changeChosenDays(int index) {
    chosenDays[index] = !chosenDays[index];
    emit(ChangeChosenDaysState());
  }

  Future<void> getRemainingProgramSessions({
    required int programId,
    required int userId,
  }) async {
    getRemainingProgramSessionsLoader = true;
    emit(GetRemainingProgramSessionsLoadingState());

    final result = await getRemainingProgramSessionsUsecase.call(
      parameter: GetRemainingProgramSessionsParameters(
        programId: programId,
        userId: userId,
      ),
    );

    result.fold(
      (failure) {
        getRemainingProgramSessionsLoader = false;
        emit(
          GetRemainingProgramSessionsErrorState(errorMessage: failure.message),
        );
      },
      (data) {
        getRemainingProgramSessionsLoader = false;
        getRemainingProgramSessionsEntity = data;
        emit(GetRemainingProgramSessionsSuccessState());
      },
    );
  }

  bool getChangeInstructorReasonsLoader = false;

  GetChangeInstructorReasonsEntity? getChangeInstructorReasonsEntity;
  GetChangeInstructorReasonsUsecase getChangeInstructorReasonsUsecase;

  Future<void> getChangeInstructorReasons() async {
    getChangeInstructorReasonsLoader = true;
    emit(GetChangeInstructorReasonsLoadingState());

    final result = await getChangeInstructorReasonsUsecase.call(
      parameter: NoParameter(),
    );

    result.fold(
      (failure) {
        getChangeInstructorReasonsLoader = false;
        emit(GetChangeInstructorReasonsErrorState(failure.message));
      },
      (data) {
        getChangeInstructorReasonsLoader = false;
        getChangeInstructorReasonsEntity = data;
        initChangeLecturerSessionReasons();
        emit(GetChangeInstructorReasonsSuccessState());
      },
    );
  }

  bool getInstructorsLoader = false;
  GetInstructorsEntity? getInstructorsEntity;
  GetInstructorsUsecase getInstructorsUsecase;
  RequestToFindInstructorUsecase requestToFindInstructorUsecase;
  RequestToFindInstructorEntity? requestToFindInstructorEntity;
  bool requestTofindInstructorLoader = false;

  Future<void> findInstructor({required BuildContext context}) async {
    requestTofindInstructorLoader = true;
    List<GetRemainigProgramSessionsDatumEntity> sessionsToSend = [];

    if (sameDates) {
      sessionsToSend = getRemainingProgramSessionsEntity?.data ?? [];
    } else if (newDates) {
      sessionsToSend = specifiedDates;
    }

    if (sessionsToSend.isEmpty) {
      requestTofindInstructorLoader = false;
      emit(
        ChangeInstructorErrorState(
          errorMessage: "لا توجد مواعيد محددة لتغيير المحاضر",
        ),
      );
      delightfulToast(
        message: "لا يوجد مواعيد محددة لتغيير المحاضر",
        context: context,
      );
      return;
    }
    emit(FindInstructorLoadingState());
    log("sessions $sessionsToSend");
    log("user id $selectedStudentId");
    log("p id ${context.read<LectureCubit>().currentProgramId.toString()}");

    final result = await requestToFindInstructorUsecase.call(
      parameter: RequestToFindInstructorParameters(
        data: RequestToFindInstructorTojson(
          sessions: sessionsToSend,
          userId: selectedStudentId.toString(),
          contentId: "1",
          programId: context.read<LectureCubit>().currentProgramId.toString(),
        ),
      ),
    );

    result.fold(
      (l) {
        requestTofindInstructorLoader = false;
        emit(FindInstructorErrorState(errorMessage: l.message));
      },
      (r) {
        requestTofindInstructorLoader = false;
        requestToFindInstructorEntity = r;
        emit(FindInstructorSuccessState());
        delightfulToast(message: "تم ارسال الطلب بنجاح", context: context);
        Navigator.pushNamed(
          context,
          RoutePaths.lectureView,
          arguments: {
            "programId": context.read<LectureCubit>().currentProgramId,
          },
        );
      },
    );
  }
}
