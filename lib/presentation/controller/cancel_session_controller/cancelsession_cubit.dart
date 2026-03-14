import 'dart:developer';

import 'package:eazifly_student/core/base_usecase/base_usecase.dart';
import 'package:eazifly_student/data/models/sessions/cancel_session_tojson.dart';
import 'package:eazifly_student/data/models/sessions/change_session_date_tojson.dart';
import 'package:eazifly_student/domain/entities/sessions/cancel_session_entity.dart';
import 'package:eazifly_student/domain/entities/sessions/change_session_date_entity.dart';
import 'package:eazifly_student/domain/entities/sessions/get_cancel_session_reason_entity.dart';
import 'package:eazifly_student/domain/entities/sessions/get_instructor_availabilities_entity.dart';
import 'package:eazifly_student/domain/use_cases/cancel_session_usecase.dart';
import 'package:eazifly_student/domain/use_cases/change_session_date_usecase.dart';
import 'package:eazifly_student/domain/use_cases/get_cancel_session_reasons_usecase.dart';
import 'package:eazifly_student/domain/use_cases/get_instructor_availabilities_usecase.dart';
import 'package:eazifly_student/presentation/controller/lecture/lecture_cubit.dart';
import 'package:eazifly_student/presentation/controller/my_programs/myprograms_cubit.dart';
import 'package:eazifly_student/presentation/view/lecture/cancel_session_view/widgets/cancel_sessions_reasons_body.dart';
import 'package:eazifly_student/presentation/view/lecture/cancel_session_view/widgets/choose_new_dates_options_body.dart';
import 'package:eazifly_student/presentation/view/subscription_details_view/widgets/imports.dart';

import '../../../data/models/sessions/get_instructor_availabilities_model.dart';

part 'cancelsession_state.dart';

class CancelSessionCubit extends Cubit<CancelSessionState> {
  CancelSessionCubit({
    required this.getInstructorAvailabilitiesUsecase,
    required this.getCancelSessionReasonsUsecase,
    required this.cancelSessionUsecase,
    required this.changeSessionDateUsecase,
  }) : super(CancelsessionInitial());
  List<bool> cancelSessionReasons = [];

  initCancelSessionReasons() {
    if (getCancelReasonsEntity?.data != null) {
      cancelSessionReasons = List.filled(
        getCancelReasonsEntity!.data!.length,
        false,
      );
    }
  }

  bool noChosenReason() {
    bool allFalse = cancelSessionReasons.every((element) => element == false);
    return allFalse;
  }

  // bool noDateTypeChosen() {
  //   if (chooseNewDateOption || cancelSession) {
  //     return false;
  //   } else {
  //     return true;
  //   }
  // }

  void chooseCancelReasons(int index, bool value) {
    cancelSessionReasons[index] = value;
    int reasonId = getCancelReasonsEntity?.data?[index].id ?? -1;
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

  void incrementBodyIndex() {
    if (bodyIndex < bodies.length) {
      if (cancelSession) {
        bodyIndex += 1;
        linearIndicatorPercent += .5;
      } else {
        bodyIndex++;
        linearIndicatorPercent += .25;
      }
    }
    emit(IncrementBodyIndexState());
  }

  void decrementBodyIndex(BuildContext context) {
    if (bodyIndex > 0) {
      if (cancelSession) {
        bodyIndex -= 1;
        linearIndicatorPercent -= .5;
      } else {
        bodyIndex--;
        linearIndicatorPercent -= .25;
      }
    } else {
      back(context);
    }
    emit(DecrementBodyIndexState());
  }

  bool chooseNewDateOption = false;
  bool cancelSession = false;

  void toggleChooseNewDateOption() {
    chooseNewDateOption = !chooseNewDateOption;
    cancelSession = false;
    emit(ToggleTimeTypeState());
  }

  void toggleCancelSession() {
    cancelSession = !cancelSession;
    chooseNewDateOption = false;
    emit(ToggleTimeTypeState());
  }

  List<Widget> bodies = [
    const CancelSessionsReasonsBody(),
    const ChooseNewDatesOptionsBody(),
    // const SpecifyNewDatesBody(),
    // const ChooseProperLecturerBody(),
  ];

  bool getCancelReasonsLoader = false;
  GetCancelSessionReasonEntity? getCancelReasonsEntity;
  GetCancelSessionReasonsUsecase getCancelSessionReasonsUsecase;

  Future<void> getCancelReasons() async {
    getCancelReasonsLoader = true;
    emit(GetCancelReasonsLoadingState());
    final result = await getCancelSessionReasonsUsecase.call(
      parameter: NoParameter(),
    );
    result.fold(
      (failure) {
        getCancelReasonsLoader = false;
        emit(GetCancelReasonsErrorState(failure.message));
      },
      (data) {
        getCancelReasonsLoader = false;
        getCancelReasonsEntity = data;
        initCancelSessionReasons();
        emit(GetCancelReasonsSuccessState());
      },
    );
  }

  bool getInstructorAvailabilitiesLoader = false;
  GetInstructorAvailabilitiesEntity? getInstructorAvailabilitiesEntity;
  GetInstructorAvailabilitiesUsecase getInstructorAvailabilitiesUsecase;

  Future<void> getInstructorAvailabilities({
    required int instructorId,
    required int duration,
    required BuildContext context,
  }) async {
    // var lectureCubit = context.read<LectureCubit>();
    int userSubscriptionId = 1; // TODO
    getInstructorAvailabilitiesLoader = true;
    emit(GetInstructorAvailabilitiesLoadingState());
    final result = await getInstructorAvailabilitiesUsecase.call(
      parameter: GetInstructorAvailabilitiesParameters(
        userSubscriptionId: userSubscriptionId,
      ),
    );
    result.fold(
      (failure) {
        getInstructorAvailabilitiesLoader = false;
        emit(GetInstructorAvailabilitiesErrorState(failure.message));
      },
      (data) {
        getInstructorAvailabilitiesLoader = false;
        getInstructorAvailabilitiesEntity = data;
        emit(GetInstructorAvailabilitiesSuccessState());
      },
    );
  }

  bool changeSessionDateLoader = false;
  ChangeSessionDateEntity? changeSessionDateEntity;
  ChangeSessionDateUsecase changeSessionDateUsecase;

  bool postCancelSessionLoader = false;
  CancelSessionEntity? postCancelSessionEntity;
  CancelSessionUsecase cancelSessionUsecase;

  Future<void> postCancelSession(BuildContext context) async {
    int currentStudentIndex = context.read<LectureCubit>().currentUserIndex;
    log("$currentStudentIndex");
    log(
      "host is ${context.read<MyProgramsCubit>().getAssignedChildrenToProgramEntity?.data?.first.host}",
    );
    int sessionId =
        context
            .read<MyProgramsCubit>()
            .getAssignedChildrenToProgramEntity
            ?.data?[currentStudentIndex]
            .nextSession
            ?.id ??
        -1;
    if (sessionId == -1) {
      delightfulToast(message: "حدث خطأ", context: context);
      postCancelSessionLoader = false;
      emit(PostCancelSessionErrorState("حدث خطأ"));

      return;
    }
    log("cancel this session id $sessionId");
    postCancelSessionLoader = true;
    emit(PostCancelSessionLoadingState());
    final result = await cancelSessionUsecase.call(
      parameter: CancelSessionParameters(
        data: CancelSessionTojson(
          reasonsIds: selectedReasonsIds,
          sessionId: sessionId,
        ),
      ),
    );
    result.fold(
      (failure) {
        postCancelSessionLoader = false;
        emit(PostCancelSessionErrorState(failure.message));
      },
      (data) {
        delightfulToast(message: "${data.message}", context: context);
        Future.delayed(const Duration(milliseconds: 300), () {
          if (!context.mounted) return;
          Navigator.pushNamedAndRemoveUntil(
            context,
            RoutePaths.layoutPath,
            (route) => false,
          );
        });
        postCancelSessionLoader = false;
        postCancelSessionEntity = data;
        emit(PostCancelSessionSuccessState());
      },
    );
  }

  //! change date
  // String specifiedDay = "";
  TextEditingController dayController = TextEditingController();
  TextEditingController timeController = TextEditingController();

  // String? selectedDayName;
  TimeOfDay? selectedTime;
  GetInstructorAvailabilitieDayModel? selectedTimeSlotData;

  // تحديث دالة changeSessionDate لتستخدم البيانات المحفوظة
  Future<void> changeSessionDate({
    required int sessionId,
    required BuildContext context,
  }) async {
    // التحقق من وجود البيانات المطلوبة
    if (dayController.text.isEmpty || selectedTimeSlotData == null) {
      log("Error: Day or time slot data not selected");
      emit(ChangeSessionDateErrorState("يرجى تحديد اليوم والوقت"));
      return;
    }

    changeSessionDateLoader = true;
    emit(ChangeSessionDateLoadingState());

    // استخراج الوقت من selectedTimeSlotData بدلاً من timeController
    String startTime = selectedTimeSlotData?.startTime ?? "";
    if (startTime.isEmpty) {
      log("Error: Start time is empty");
      emit(ChangeSessionDateErrorState("خطأ في بيانات الوقت"));
      return;
    }

    // التأكد من أن الوقت في فورمات HH:MM
    String formattedTime = startTime;
    if (startTime.length > 5) {
      formattedTime = startTime.substring(0, 5);
    }

    // الحصول على التاريخ المنسق
    String sessionDate = _formatSessionDate();
    if (sessionDate.isEmpty) {
      log("Error: Could not get session date");
      emit(ChangeSessionDateErrorState("خطأ في الحصول على تاريخ الجلسة"));
      return;
    }

    final changeSessionData = ChangeSessionDateTojson(
      day: dayController.text,
      sessionDate: sessionDate,
      sessionTime: formattedTime,
    );

    log("=== Sending change session request ===");
    log("Day: ${changeSessionData.day}");
    log("Session Date: ${changeSessionData.sessionDate}");
    log("Session Time: ${changeSessionData.sessionTime}");
    log("====================================");

    final result = await changeSessionDateUsecase.call(
      parameter: ChangeSessionDateParameters(
        data: changeSessionData,
        sessionId: sessionId,
      ),
    );

    result.fold(
      (failure) {
        changeSessionDateLoader = false;
        log("Change session date failed: ${failure.message}");
        delightfulToast(message: failure.message, context: context);
        emit(ChangeSessionDateErrorState(failure.message));
      },
      (data) {
        changeSessionDateLoader = false;
        changeSessionDateEntity = data;
        // Navigator.pushReplacementNamed(context, RoutePaths.layoutPath);
        log("Change session date success: ${data.message}");
        emit(ChangeSessionDateSuccessState());
      },
    );
  }

  // دالة لتنسيق التاريخ حسب المطلوب من الـ API
  String _formatSessionDate() {
    if (selectedDate == null) return "";

    return "${selectedDate!.year}-"
        "${selectedDate!.month.toString().padLeft(2, '0')}-"
        "${selectedDate!.day.toString().padLeft(2, '0')}";
  }

  void saveSelectedScheduleData({
    required String dayName,
    required dynamic timeSlotData,
  }) {
    // dayController.text = dayName;
    selectedTimeSlotData = timeSlotData;

    // حفظ البيانات في الـ Controllers
    dayController.text = dayName;
    if (timeSlotData != null) {
      timeController.text =
          "${timeSlotData.startTime} - ${timeSlotData.endTime}";

      // طباعة جميع بيانات الـ time slot للتحقق
      log("=== Selected Time Slot Data ===");
      log("Day: $dayName");
      log("Start Time: ${timeSlotData.startTime}");
      log("End Time: ${timeSlotData.endTime}");
      // log("Full Date: ${timeSlotData.fullDate}");
      log("================================");
    }

    emit(ChangeSpecifiedDayState());
  }

  // دالة محسنة للتحقق من البيانات قبل الإرسال
  bool isScheduleDataComplete() {
    bool isComplete =
        dayController.text.isNotEmpty &&
        timeController.text.isNotEmpty &&
        selectedTimeSlotData != null &&
        selectedTimeSlotData?.fullDate != null;

    log("Schedule data completeness check:");
    log("Day controller: ${dayController.text}");
    log("Time controller: ${timeController.text}");
    log(
      "Selected time slot data: ${selectedTimeSlotData != null ? 'Available' : 'Null'}",
    );
    log("Full date available: ${selectedTimeSlotData?.fullDate ?? 'Null'}");
    log("Is complete: $isComplete");

    return isComplete;
  }
  DateTime? selectedDate;
  // تحديث دالة changeSpecifiedDay لتكون أكثر شمولية
  void changeSpecifiedDay(String day, DateTime? date) {
    dayController.text = day;
    selectedDate = date; // احفظ التاريخ الفعلي
    selectedTimeSlotData = null;
    timeController.clear();
    selectedTime = null;
    emit(ChangeSpecifiedDayState());
  }
}
