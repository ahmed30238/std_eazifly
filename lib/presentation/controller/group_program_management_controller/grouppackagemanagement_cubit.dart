// ignore_for_file: unnecessary_null_comparison

import 'dart:developer';

import 'package:eazifly_student/core/enums/session_type.dart';
import 'package:eazifly_student/core/enums/week_days.dart';
import 'package:eazifly_student/core/service_locator/service_locator.dart';
import 'package:eazifly_student/data/models/find_instructor/request_to_find_instructor_tojson.dart';
import 'package:eazifly_student/data/models/order_and_subscribe/assign_appointments/create_meeting_sessions_tojson.dart';
import 'package:eazifly_student/data/models/order_and_subscribe/assign_appointments/get_instructors_tojson.dart';
import 'package:eazifly_student/domain/entities/change_instructor/get_remaining_program_sessions_entity.dart';
import 'package:eazifly_student/domain/entities/children_entities/get_my_children_entity.dart';
import 'package:eazifly_student/domain/entities/create_meeting_sessions_entity.dart';
import 'package:eazifly_student/domain/entities/find_instructor/request_to_find_instructor_entity.dart';
import 'package:eazifly_student/domain/entities/get_instructors_entity.dart';
import 'package:eazifly_student/domain/entities/get_order_details_entity.dart';
import 'package:eazifly_student/domain/entities/group_programs/get_program_group_entity.dart';
import 'package:eazifly_student/domain/use_cases/create_meeting_assignment_usecase.dart';
import 'package:eazifly_student/domain/use_cases/get_children_usecase.dart';
import 'package:eazifly_student/domain/use_cases/get_instructors_usecase.dart';
import 'package:eazifly_student/domain/use_cases/get_order_details_usecase.dart';
import 'package:eazifly_student/domain/use_cases/request_to_find_instructor_usecase.dart';
import 'package:eazifly_student/presentation/controller/add_new_student_data_to_program_controller/add_new_student_data_to_program_cubit.dart';
import 'package:eazifly_student/presentation/controller/layout/layout_cubit.dart';
import 'package:eazifly_student/presentation/view/group_package_management_view/widgets/chosen_lecturer.dart';
import 'package:eazifly_student/presentation/view/group_package_management_view/widgets/chosen_student_body.dart';
import 'package:eazifly_student/presentation/view/group_package_management_view/widgets/repeated_weekly_session.dart';
import 'package:eazifly_student/presentation/view/group_package_management_view/widgets/specify_all_sessions_dates.dart';
import 'package:eazifly_student/presentation/view/layout/home_page/home_page.dart';
import 'package:eazifly_student/presentation/view/subscription_details_view/widgets/imports.dart';

import '../../../data/models/group_programs_models/get_program_groups.dart';
import '../../../data/models/order_and_subscribe/assign_appointments/add_weekly_appointments_tojson.dart';
import '../../../domain/entities/add_weekly_appointments_entity.dart';
import '../../../domain/use_cases/get_program_groups_usecase.dart';

part 'grouppackagemanagement_state.dart';

class GroupPackageManagementCubit extends Cubit<GroupPackageManagementState> {
  GroupPackageManagementCubit({
    required this.getChildrenUsecase,
    required this.createMeetingSessionsUsecase,
    required this.getOrderDetailsUsecase,
    required this.getInstructorsUsecase,
    required this.requestToFindInstructorUsecase,
    required this.getProgramGroupsUseCase,
  }) : super(GroupPackageManagementInitial());

  //! ui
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

  List<TextEditingController> dayController = [];

  changeSpecifiedDay(String day, int sessionIndex) {
    dayController[sessionIndex].text = day;
    emit(ChangeSpecifiedDayState());
  }

  Future<void> showUnifiedTimePickerDialog({
    required BuildContext context,
    required int sessionIndex,
    required int programId,
    required String timeType,
  }) async {
    TimeOfDay? initialTime;
    switch (timeType) {
      case 'regular':
        initialTime = sessionIndex < selectedTimesOfDay.length
            ? selectedTimesOfDay[sessionIndex]
            : TimeOfDay.now();
        break;
      case 'from':
        initialTime = sessionIndex < selectedFromTimes.length
            ? selectedFromTimes[sessionIndex]
            : TimeOfDay.now();
        break;
      case 'to':
        initialTime = sessionIndex < selectedToTimes.length
            ? selectedToTimes[sessionIndex]
            : TimeOfDay.now();
        break;
      default:
        initialTime = TimeOfDay.now();
    }

    if (initialTime != null &&
        initialTime.minute != 0 &&
        initialTime.minute != 30) {
      initialTime = TimeOfDay(hour: initialTime.hour, minute: 0);
    }

    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: initialTime ?? TimeOfDay.now(),
      builder: (BuildContext context, Widget? child) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: false),
          child: Theme(
            data: Theme.of(
              context,
            ).copyWith(timePickerTheme: const TimePickerThemeData()),
            child: child!,
          ),
        );
      },
    );

    if (picked != null) {
      TimeOfDay correctedTime = _roundToNearestHalfHour(picked);
      if (!context.mounted) return;

      switch (timeType) {
        case 'regular':
          changeSelectedTime(correctedTime, sessionIndex, context, programId);
          break;
        case 'from':
          changeSelectedFromTime(
            context,
            correctedTime,
            sessionIndex,
            programId,
          );
          break;
        case 'to':
          changeSelectedToTime(context, correctedTime, sessionIndex, programId);
          break;
      }
    }
  }

  TimeOfDay _roundToNearestHalfHour(TimeOfDay time) {
    int minute = time.minute;
    if (minute <= 15) return TimeOfDay(hour: time.hour, minute: 0);
    if (minute <= 45) return TimeOfDay(hour: time.hour, minute: 30);
    return TimeOfDay(hour: (time.hour + 1) % 24, minute: 0);
  }

  List<TextEditingController> specifyAllDayController = [];

  int selectedLecturerIndex = 0;

  changeLecturerIndex(int index) {
    selectedLecturerIndex = index;
    emit(ChangeLecturerIndexState());
  }

  final List<String> tabs = ["مواعيد ثابتة", 'مواعيد مرنة'];
  int selectedStudentIndex = 0;

  void incrementSelectedStudentIndex(BuildContext context) {
    log("${addedChildren?.length}");
    if (addedChildren != null &&
        selectedStudentIndex < addedChildren!.length - 1) {
      delightfulToast(
        message:
            "تم إضافة الطالب ${addedChildren?[selectedStudentIndex].firstName}",
        context: context,
      );
      selectedStudentIndex++;
    } else {
      Navigator.pushNamedAndRemoveUntil(
        context,
        RoutePaths.layoutPath,
        (route) => false,
      );
    }
    log("$selectedStudentIndex");
    emit(IncrementSelectedStudentndex());
  }

  List<bool> isDoneAdded = [];

  initIsDoneAdded() {
    log("inited");
    isDoneAdded = [];
    if (addedUsersIds.isNotEmpty) {
      isDoneAdded = List.filled(addedUsersIds.length, false);
    }
    log("l ${isDoneAdded.length}");
  }

  void changeIsDoneAdded(int index) {
    isDoneAdded[index] = true;
    emit(ChangeIsDoneAddedState());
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

  int tapbarIndex = 0;

  void changeTapbarIndex(int index) {
    tapbarIndex = index;
    emit(ChangeTapBarIndexState());
  }

  List<Widget> subTabbarBody({
    required BuildContext context,
    required int programId,
  }) {
    return [
      RepeatedWeeklySession(programId: programId),
      SpecifyAllSessionsDates(programId: programId),
    ];
  }

  //! TimePicker
  List<TimeOfDay?> selectedTimesOfDay = [];
  List<String> selectedTimes = [];

  void initializeSessionTimes(int numberOfSessions) {
    selectedTimesOfDay = List<TimeOfDay?>.filled(numberOfSessions, null, growable: true);
    selectedTimes = List.filled(numberOfSessions, "24 ساعة", growable: true);
  }

  void checkAndCallAddWeeklyAppointments(
    BuildContext context,
    int programId,
  ) async {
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
      if (!context.mounted) return;
      await getInstructors(context, programId);
    }
  }

  void changeSelectedTime(
    TimeOfDay timeOfDay,
    int sessionIndex,
    BuildContext context,
    int programId,
  ) {
    TimeOfDay correctedTime = _roundToNearestHalfHour(timeOfDay);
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
    checkAndCallAddWeeklyAppointments(context, programId);
  }

  Future<void> showTimePickerDialog(
    BuildContext context,
    int sessionIndex,
    int programId,
  ) async {
    await showUnifiedTimePickerDialog(
      context: context,
      sessionIndex: sessionIndex,
      programId: programId,
      timeType: 'regular',
    );
  }

  String getTimeForServer(int sessionIndex) {
    if (sessionIndex < selectedTimesOfDay.length &&
        selectedTimesOfDay[sessionIndex] != null) {
      TimeOfDay correctedTime = _roundToNearestHalfHour(
        selectedTimesOfDay[sessionIndex]!,
      );
      return '${correctedTime.hour.toString().padLeft(2, '0')}:${correctedTime.minute.toString().padLeft(2, '0')}';
    }
    return '';
  }

  static GroupPackageManagementCubit get(context) => BlocProvider.of(context);

  int stepperIndex = 1;

  void incrementStepperIndex(BuildContext context, int programId) {
    if (stepperIndex < bodies(programId).length - 1) {
      stepperIndex++;
    } else {
      LayoutCubit.get(context).changeIndex(1);
      Navigator.pushNamedAndRemoveUntil(
        context,
        RoutePaths.layoutPath,
        (route) => false,
      );
    }
    emit(ChangeStepperIndexState());
  }

  void decrementStepperIndex(BuildContext context) {
    if (stepperIndex > 1) {
      stepperIndex--;
    } else {
      Navigator.pop(context);
    }
    emit(ChangeStepperIndexState());
  }

  List<Widget> bodies(int programId) {
    return [
      const SizedBox(),
      BlocProvider.value(
        value: sl<AddNewStudentDataToProgramCubit>(),
        child: ChosenStudentBody(programId: programId),
      ),
      ChosenLecturer(orderProgramId: programId),
    ];
  }

  bool addMyself = false;
  int? numberOfAllowed;
  int? numberOfAlreadySubscribed;
  int studentCounter = 0;

  bool checkCanAddToThisProgramValidation(BuildContext context) {
    numberOfAlreadySubscribed =
        getOrderDetailsEntity?.data?.numberOfSubscriptions ?? 0;
    numberOfAllowed = getOrderDetailsEntity?.data?.orderStudentNumber ?? 0;
    int totalStudents = numberOfAlreadySubscribed! + studentCounter;

    log(
      "allowed: $numberOfAllowed | already: $numberOfAlreadySubscribed | counter: $studentCounter | total: $totalStudents",
    );

    if (totalStudents >= numberOfAllowed!) {
      delightfulToast(
        message:
            "لقد وصلت الي الحد الاقصي لعدد الطلاب المسموح به في هذا البرنامج",
        context: context,
      );
      return false;
    }
    return true;
  }

  void toggleMyself(BuildContext context) {
    if (!addMyself) {
      if (!checkCanAddToThisProgramValidation(context)) return;
    }
    addMyself = !addMyself;
    if (addMyself && !addedUsersIds.contains(loginData?.id)) {
      studentCounter++;
      addedUsersIds.add(loginData?.id ?? -1);
    } else if (!addMyself && addedUsersIds.contains(loginData?.id)) {
      studentCounter--;
      addedUsersIds.remove(loginData?.id ?? -1);
    }
    log("user id $addedUsersIds");
    emit(ToggleAddMySelfState());
  }

  void changeChosen(int index, BuildContext context) {
    if (index >= 0 && index < chosen.length) {
      if (!chosen[index]) {
        if (!checkCanAddToThisProgramValidation(context)) return;
      }
      chosen[index] = !chosen[index];
      if (chosen[index]) {
        studentCounter++;
        if (!addedUsersIds.contains(
          getMyChildrenEntity?.data?[index].id ?? -1,
        )) {
          addedUsersIds.add(getMyChildrenEntity?.data?[index].id ?? -1);
        }
      } else {
        studentCounter--;
        addedUsersIds.remove(getMyChildrenEntity?.data?[index].id ?? -1);
      }
      log("ids {$addedUsersIds}");
      emit(ChangeChosenState());
    }
  }

  List<bool> chosen = [];

  bool getMyChildrenLoader = false;
  GetMyChildrenEntity? getMyChildrenEntity;
  GetChildrenUsecase getChildrenUsecase;

  Future<void> getMyChildren() async {
    getMyChildrenLoader = true;
    emit(GetMyChildrenLoadingState());
    final result = await getChildrenUsecase.call(
      parameter: GetMyChildernParameters(childernsStatus: true),
    );
    result.fold(
      (l) {
        getMyChildrenLoader = false;
        emit(GetMyChildrenErrorState(errorMessage: l.message));
      },
      (r) {
        getMyChildrenLoader = false;
        getMyChildrenEntity = r;
        initIsChosen();
        emit(GetMyChildrenSuccessState());
      },
    );
  }

  void initIsChosen() {
    if (getMyChildrenEntity?.data != null) {
      chosen = List.filled(getMyChildrenEntity!.data!.length, false);
    }
  }

  List<int> addedUsersIds = [];
  List<MyChildEntity>? addedChildren = [];

  void fillAddedChildrenData() {
    addedChildren = [];
    for (var id in addedUsersIds) {
      addedChildren?.addAll(
        getMyChildrenEntity?.data
                ?.where((element) => element.id == id)
                .toList() ??
            [],
      );
    }
    if (addedUsersIds.contains(loginData?.id)) {
      addedChildren?.add(
        MyChildEntity(
          firstName: loginData?.firstName,
          lastName: loginData?.lastName,
          image: loginData?.image,
          id: loginData?.id,
        ),
      );
    }
    initIsDoneAdded();
    log("$addedChildren");
  }

  bool getMyOrdersLoader = false;
  bool createMeetingSessionsLoader = false;
  GetOrderDetailsEntity? getOrderDetailsEntity;
  CreateMeetingSessionsEntity? createMeetingSessionsEntity;
  GetOrderDetailsUsecase getOrderDetailsUsecase;
  CreateMeetingSessionsUsecase createMeetingSessionsUsecase;

  Future<void> getOrderDetails({required int orderId}) async {
    getMyOrdersLoader = true;
    emit(GetMyOrdersLoadingState());

    final result = await getOrderDetailsUsecase.call(
      parameter: GetOrderDetailsPaameters(orderId: orderId),
    );

    result.fold(
      (failure) {
        getMyOrdersLoader = false;
        emit(GetMyOrdersErrorState(failure.message));
      },
      (data) {
        getMyOrdersLoader = false;
        getOrderDetailsEntity = data;

        int numberOfSessionsPerWeek =
            int.tryParse(
              getOrderDetailsEntity?.data?.numberOfSessionPerWeek ?? "0",
            ) ??
            0;
        int numberOfSessions =
            getOrderDetailsEntity?.data?.numberOfSessions ?? 0;

        for (var c in dayController) {
          c.dispose();
        }
        for (var c in specifyAllDayController) {
          c.dispose();
        }
        for (var c in hoursControllers) {
          c.dispose();
        }
        for (var c in fromControllers) {
          c.dispose();
        }
        for (var c in toControllers) {
          c.dispose();
        }

        dayController.clear();
        specifyAllDayController.clear();
        hoursControllers.clear();
        fromControllers.clear();
        toControllers.clear();

        for (int i = 0; i < numberOfSessionsPerWeek; i++) {
          dayController.add(TextEditingController());
          hoursControllers.add(TextEditingController());
        }
        for (int i = 0; i < numberOfSessions; i++) {
          specifyAllDayController.add(TextEditingController());
          fromControllers.add(TextEditingController());
          toControllers.add(TextEditingController());
        }

        initializeSessionTimes(numberOfSessionsPerWeek);
        initializeFromTimes(numberOfSessions);
        initializeToTimes(numberOfSessions);
        emit(GetMyOrdersSuccessState());
      },
    );
  }

  List<AddWeeklyAppointmentsDatumEntity> specifiedDates = [];

  void checkAndCallSpecifyAllDatesAppointments(
    BuildContext context,
    int programId,
  ) async {
    bool allSessionsComplete = true;
    int numberOfSessions = getOrderDetailsEntity?.data?.numberOfSessions ?? 0;

    for (int i = 0; i < numberOfSessions; i++) {
      if (i >= specifyAllDayController.length ||
          specifyAllDayController[i].text.isEmpty) {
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
      await getInstructors(context, programId);
      log("All sessions completed - specifyAllDatesAppointments called");
    }
  }

  changeSpecifiedAllDay(
    BuildContext context,
    String day,
    int sessionIndex,
    int programId,
  ) {
    if (sessionIndex < specifyAllDayController.length) {
      specifyAllDayController[sessionIndex].text = day;
      emit(ChangeSpecifiedDayState());
      checkAndCallSpecifyAllDatesAppointments(context, programId);
    }
  }

  void changeSelectedFromTime(
    BuildContext context,
    TimeOfDay timeOfDay,
    int sessionIndex,
    int programId,
  ) {
    TimeOfDay correctedTime = _roundToNearestHalfHour(timeOfDay);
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
    checkAndCallSpecifyAllDatesAppointments(context, programId);
  }

  void changeSelectedToTime(
    BuildContext context,
    TimeOfDay timeOfDay,
    int sessionIndex,
    int programId,
  ) {
    TimeOfDay correctedTime = _roundToNearestHalfHour(timeOfDay);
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
    checkAndCallSpecifyAllDatesAppointments(context, programId);
  }

  void specifyAllDatesAppointments() {
    specifiedDates.clear();
    int numberOfSessions = getOrderDetailsEntity?.data?.numberOfSessions ?? 0;

    for (int i = 0; i < numberOfSessions; i++) {
      if (i < specifyAllDayController.length &&
          i < selectedFromTimes.length &&
          i < selectedToTimes.length &&
          specifyAllDayController[i].text.isNotEmpty &&
          selectedFromTimes[i] != null &&
          selectedToTimes[i] != null) {
        int selectedDayIndex = WeekDaysEnum.values.indexWhere(
          (day) => day.title == specifyAllDayController[i].text,
        );

        if (selectedDayIndex != -1) {
          DateTime now = DateTime.now();
          int daysDifference = (selectedDayIndex + 1) - now.weekday;
          if (daysDifference <= 0) daysDifference += 7;
          DateTime targetDate = now.add(Duration(days: daysDifference));

          specifiedDates.add(
            AddWeeklyAppointmentsDatumEntity(
              start: DateTime(
                targetDate.year,
                targetDate.month,
                targetDate.day,
                selectedFromTimes[i]!.hour,
                selectedFromTimes[i]!.minute,
              ),
              end: DateTime(
                targetDate.year,
                targetDate.month,
                targetDate.day,
                selectedToTimes[i]!.hour,
                selectedToTimes[i]!.minute,
              ),
            ),
          );
        }
      }
    }

    log("Specified dates filled: ${specifiedDates.length} appointments");
    log(
      "Specified dates: ${specifiedDates.map((e) => '${e.start} - ${e.end}').toList()}",
    );
  }

  Future<void> createMeetingSessions(BuildContext context) async {
    createMeetingSessionsLoader = true;
    log(
      "started | addedUsersIds: $addedUsersIds | selectedStudentIndex: $selectedStudentIndex",
    );

    if (addedUsersIds.isEmpty) {
      createMeetingSessionsLoader = false;
      emit(CreateMeetingSessionsErrorState("لا توجد مستخدمين مضافين"));
      return;
    }

    if (selectedStudentIndex < 0 ||
        selectedStudentIndex >= addedUsersIds.length) {
      createMeetingSessionsLoader = false;
      emit(CreateMeetingSessionsErrorState("فهرس الطالب غير صحيح"));
      return;
    }

    int userId = addedUsersIds[selectedStudentIndex];
    if (userId == -1) {
      createMeetingSessionsLoader = false;
      emit(CreateMeetingSessionsErrorState("معرف المستخدم غير صحيح"));
      return;
    }

    int instructorId =
        getInstructorsEntity?.data?[selectedLecturerIndex].id ?? 0;
    int subscriptionId =
        int.tryParse(getOrderDetailsEntity?.data?.subscriptionId ?? "0") ?? 0;

    // بناء الـ appointments بناءً على التاب المختار
    // tapbarIndex == 0 → RepeatedWeekly (dayController + time)
    // tapbarIndex == 1 → SpecifyAllSessions (specifyAllDayController + from time)
    List<MeetingAppointment> appointments = [];
    if (tapbarIndex == 0) {
      for (int i = 0; i < dayController.length; i++) {
        String dayText = dayController[i].text;
        String serverTime = getTimeForServer(i);
        if (dayText.isNotEmpty && serverTime.isNotEmpty) {
          String dayInEnglish = WeekDaysEnum.values
              .firstWhere((element) => element.title == dayText)
              .requestValue;
          if (dayInEnglish.isNotEmpty) {
            appointments.add(
              MeetingAppointment(
                day: dayInEnglish.toLowerCase(),
                time: serverTime,
              ),
            );
          }
        }
      }
    } else {
      for (int i = 0; i < specifyAllDayController.length; i++) {
        String dayText = specifyAllDayController[i].text;
        String fromTime = getFromTimeForServer(i);
        if (dayText.isNotEmpty && fromTime.isNotEmpty) {
          String dayInEnglish = WeekDaysEnum.values
              .firstWhere((element) => element.title == dayText)
              .requestValue;
          if (dayInEnglish.isNotEmpty) {
            appointments.add(
              MeetingAppointment(
                day: dayInEnglish.toLowerCase(),
                time: fromTime,
              ),
            );
          }
        }
      }
    }

    log(
      "userId: $userId | instructorId: $instructorId | subscriptionId: $subscriptionId | appointments: ${appointments.length}",
    );

    emit(CreateMeetingSessionsLoadingState());

    final result = await createMeetingSessionsUsecase.call(
      parameter: CreateMeetingSessionsParameters(
        data: CreateMeetingSessionsToJson(
          subscriptionId: subscriptionId,
          instructorId: instructorId,
          userId: userId,
          appointments: appointments,
        ),
      ),
    );

    result.fold(
      (failure) {
        log("failed: ${failure.message}");
        createMeetingSessionsLoader = false;
        delightfulToast(message: failure.message, context: context);
        emit(CreateMeetingSessionsErrorState(failure.message));
      },
      (data) {
        log("success");
        if (isDoneAdded.length > selectedStudentIndex) {
          changeIsDoneAdded(selectedStudentIndex);
        } else {
          log(
            "Warning: isDoneAdded.length (${isDoneAdded.length}) < selectedStudentIndex ($selectedStudentIndex)",
          );
        }
        createMeetingSessionsLoader = false;
        emit(CreateMeetingSessionsSuccessState());

        // Reset form after successful submission
        _resetFormFields();

        // Move to next student or finish
        incrementSelectedStudentIndex(context);
      },
    );
  }

  bool getInstructorsLoader = false;
  GetInstructorsEntity? getInstructorsEntity;
  GetInstructorsUsecase getInstructorsUsecase;

  List<TextEditingController> hoursControllers = [];
  List<TextEditingController> fromControllers = [];
  List<TextEditingController> toControllers = [];

  Future<void> getInstructors(BuildContext context, int programId) async {
    getInstructorsLoader = true;
    emit(GetInstructorsLoadingState());

    List<AppointmentData> appointments = [];
    for (int i = 0; i < dayController.length; i++) {
      String dayText = dayController[i].text;
      String serverTime = getTimeForServer(i);
      if (dayText.isNotEmpty && serverTime.isNotEmpty) {
        String dayInEnglish = WeekDaysEnum.values
            .firstWhere((element) => element.title == dayText)
            .requestValue;
        if (dayInEnglish.isNotEmpty) {
          appointments.add(
            AppointmentData(day: dayInEnglish.toLowerCase(), time: serverTime),
          );
        }
      }
    }

    log("appointments length: ${appointments.length} | programId: $programId");

    final result = await getInstructorsUsecase.call(
      parameter: GetInstructorsParameters(
        data: GetInstructorsTojson(
          programId: programId,
          userId: addedUsersIds[selectedStudentIndex],
          subscriptionId:
              int.tryParse(
                getOrderDetailsEntity?.data?.subscriptionId ?? "-1",
              ) ??
              -1,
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

  List<TimeOfDay?> selectedFromTimes = [];
  List<String> selectedFromTimesDisplay = [];

  void initializeFromTimes(int numberOfSessions) {
    selectedFromTimes = List<TimeOfDay?>.filled(numberOfSessions, null, growable: true);
    selectedFromTimesDisplay = List.filled(numberOfSessions, "24 ساعة", growable: true);
  }

  Future<void> showFromTimePickerDialog(
    BuildContext context,
    int sessionIndex,
    int programId,
  ) async {
    await showUnifiedTimePickerDialog(
      context: context,
      sessionIndex: sessionIndex,
      programId: programId,
      timeType: 'from',
    );
  }

  String getFromTimeForServer(int sessionIndex) {
    if (sessionIndex < selectedFromTimes.length &&
        selectedFromTimes[sessionIndex] != null) {
      TimeOfDay t = _roundToNearestHalfHour(selectedFromTimes[sessionIndex]!);
      return '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}';
    }
    return '';
  }

  List<TimeOfDay?> selectedToTimes = [];
  List<String> selectedToTimesDisplay = [];

  void initializeToTimes(int numberOfSessions) {
    selectedToTimes = List.filled(numberOfSessions, null);
    selectedToTimesDisplay = List.filled(numberOfSessions, "24 ساعة");
  }

  Future<void> showToTimePickerDialog(
    BuildContext context,
    int sessionIndex,
    int programId,
  ) async {
    await showUnifiedTimePickerDialog(
      context: context,
      sessionIndex: sessionIndex,
      programId: programId,
      timeType: 'to',
    );
  }

  String getToTimeForServer(int sessionIndex) {
    if (sessionIndex < selectedToTimes.length &&
        selectedToTimes[sessionIndex] != null) {
      TimeOfDay t = _roundToNearestHalfHour(selectedToTimes[sessionIndex]!);
      return '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}';
    }
    return '';
  }
  void _resetFormFields() {
    // Clear text controllers (these methods work fine)
    for (var c in hoursControllers) {
      c.clear();
    }
    for (var c in fromControllers) {
      c.clear();
    }
    for (var c in toControllers) {
      c.clear();
    }
    for (var c in dayController) {
      c.clear();
    }
    for (var c in specifyAllDayController) {
      c.clear();
    }

    // Reset time lists - reassign to new empty growable lists
    selectedTimesOfDay = List<TimeOfDay?>.filled(dayController.length, null, growable: true);
    selectedTimes = List.filled(dayController.length, "24 ساعة", growable: true);
    selectedFromTimes = List<TimeOfDay?>.filled(specifyAllDayController.length, null, growable: true);
    selectedFromTimesDisplay = List.filled(specifyAllDayController.length, "24 ساعة", growable: true);
    selectedToTimes = List<TimeOfDay?>.filled(specifyAllDayController.length, null, growable: true);
    selectedToTimesDisplay = List.filled(specifyAllDayController.length, "24 ساعة", growable: true);

    // Reset UI state
    selectedLecturerIndex = 0;
    tapbarIndex = 0;

    // Reset tab controllers to first tab
    controller?.animateTo(0);
    fixedDateController?.animateTo(0);

    // Clear specified dates
    specifiedDates = [];

    emit(ResetFormState());
  }

  @override
  Future<void> close() {
    addedChildren = [];
    addMyself = false;
    for (var c in dayController) {
      c.dispose();
    }
    dayController.clear();
    for (var c in specifyAllDayController) {
      c.dispose();
    }
    specifyAllDayController.clear();
    for (var c in hoursControllers) {
      c.dispose();
    }
    hoursControllers.clear();
    for (var c in fromControllers) {
      c.dispose();
    }
    fromControllers.clear();
    for (var c in toControllers) {
      c.dispose();
    }
    toControllers.clear();
    controller?.dispose();
    filterProgramGroupsDay.dispose();
    return super.close();
  }

  int orderId = -1;
  GlobalKey<FormState> repeatedFormKey = GlobalKey<FormState>();

  void fillOrderId(int val) {
    orderId = val;
  }

  RequestToFindInstructorUsecase requestToFindInstructorUsecase;
  RequestToFindInstructorEntity? requestToFindInstructorEntity;
  bool requestTofindInstructorLoader = false;

  Future<void> findInstructor({
    required BuildContext context,
    required String programId,
  }) async {
    requestTofindInstructorLoader = true;

    if (specifiedDates.isEmpty) {
      requestTofindInstructorLoader = false;
      emit(
        FindInstructorErrorState(
          errorMessage: "لا توجد مواعيد محددة لتغيير المحاضر",
        ),
      );
      delightfulToast(
        message: "لا يوجد مواعيد محددة لتغيير المحاضر",
        context: context,
      );
      return;
    }

    List<GetRemainigProgramSessionsDatumEntity> sessionsToSend = specifiedDates
        .map((e) {
          return GetRemainigProgramSessionsDatumEntity(
            end: e.end,
            start: e.start,
          );
        })
        .toList();

    emit(FindInstructorLoadingState());
    final result = await requestToFindInstructorUsecase.call(
      parameter: RequestToFindInstructorParameters(
        data: RequestToFindInstructorTojson(
          sessions: sessionsToSend,
          userId: addedUsersIds[selectedStudentIndex].toString(),
          contentId: 1.toString(),
          programId: programId,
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
        if (isDoneAdded.length > selectedStudentIndex) {
          changeIsDoneAdded(selectedStudentIndex);
        } else {
          log(
            "Warning: isDoneAdded.length (${isDoneAdded.length}) < selectedStudentIndex ($selectedStudentIndex)",
          );
        }
        incrementSelectedStudentIndex(context);
      },
    );
  }

  /// Showing Groups + Filtering Groups — kept for future use
  GetProgramGroupsEntity? getProgramGroupsEntity;
  GetProgramGroupsUseCase getProgramGroupsUseCase;
  bool getProgramGroupsLoader = false;

  // kept for future re-enable of group programs
  bool isGroupProgram(String programId) =>
      getOrderDetailsEntity?.data?.programIds?[programId] ==
      SessionType.oneToMany.requestValue;

  List<GetProgramGroupsDatum> filteredGroups = [];
  final TextEditingController filterProgramGroupsDay = TextEditingController();
  int selectedGroupIndex = -1;

  changeSelectedGroupIndex(int index) {
    selectedGroupIndex = index;
    emit(ChangeSelectedGroupIndexState());
  }

  Future<void> getProgramGroups() async {
    getProgramGroupsLoader = true;
    emit(GetProgramGroupsLoaderState());
    final result = await getProgramGroupsUseCase.call(
      parameter: GetProgramGroupsParameters(
        programPlanId: getOrderDetailsEntity?.data?.planId ?? 0,
      ),
    );
    result.fold(
      (l) {
        getProgramGroupsLoader = false;
        emit(GetProgramGroupsErrorState(message: l.message));
      },
      (r) {
        getProgramGroupsEntity = r;
        getProgramGroupsLoader = false;
        if (r.data != null) {
          filteredGroups = [];
          filteredGroups.addAll(r.data!);
        }
        emit(GetProgramGroupsSuccessState());
      },
    );
  }

  void changeFilteringProgramGroupsDay(String day) {
    filterProgramGroupsDay.text = day;
    filterGroups();
    emit(ChangeFilteringProgramGroupsDayState());
  }

  void filterGroups() {
    filteredGroups = [];
    if (getProgramGroupsEntity?.data != null) {
      for (var group in getProgramGroupsEntity!.data!) {
        if (group.schedule != null) {
          for (var item in group.schedule!) {
            if (item.keys.contains(filterProgramGroupsDay.text.toLowerCase())) {
              filteredGroups.add(group);
            }
          }
        }
      }
    }
    emit(FilterProgramGroupsState());
  }
}
