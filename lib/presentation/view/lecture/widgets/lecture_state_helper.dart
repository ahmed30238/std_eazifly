import 'package:eazifly_student/presentation/view/lecture/widgets/lecture_stats_row.dart';

class LectureStateHelper {
  static LectureStatesEnum getLectureState({
    required String? nextSession,
    required int? nextSessionDuration,
  }) {
    if (nextSession == null || nextSessionDuration == null) {
      return LectureStatesEnum.pending;
    }

    try {
      DateTime lectureStartTime = DateTime.parse(nextSession);
      DateTime now = DateTime.now();

      DateTime lectureEndTime = lectureStartTime.add(
        Duration(minutes: nextSessionDuration),
      );

      if (now.isBefore(lectureStartTime)) {
        return LectureStatesEnum.pending;
      } else if (now.isAfter(lectureStartTime) &&
          now.isBefore(lectureEndTime)) {
        return LectureStatesEnum.started;
      } else {
        return LectureStatesEnum.finished;
      }
    } catch (e) {
      return LectureStatesEnum.pending;
    }
  }

  static String getTimeDifference({
    required String? nextSession,
    required int? nextSessionDuration,
  }) {
    if (nextSession == null) {
      return "غير محدد";
    }

    try {
      DateTime lectureStartTime = DateTime.parse(nextSession);
      DateTime now = DateTime.now();
      Duration difference = lectureStartTime.difference(now);

      if (difference.isNegative) {
        if (nextSessionDuration != null) {
          DateTime lectureEndTime = lectureStartTime.add(
            Duration(minutes: nextSessionDuration),
          );

          if (now.isBefore(lectureEndTime)) {
            Duration remainingTime = lectureEndTime.difference(now);
            return "تنتهي خلال ${_formatDuration(remainingTime)}";
          } else {
            Duration timeSinceEnd = now.difference(lectureEndTime);
            return "انتهت منذ ${_formatDuration(timeSinceEnd)}";
          }
        } else {
          return "بدأت";
        }
      } else {
        return "تبدأ خلال ${_formatDuration(difference)}";
      }
    } catch (e) {
      return "غير محدد";
    }
  }

  static String _formatDuration(Duration duration) {
    if (duration.inDays > 0) {
      return "${duration.inDays} ${duration.inDays == 1 ? 'يوم' : 'أيام'}";
    } else if (duration.inHours > 0) {
      return "${duration.inHours} ${duration.inHours == 1 ? 'ساعة' : 'س'}";
    } else if (duration.inMinutes > 0) {
      return "${duration.inMinutes} ${duration.inMinutes == 1 ? 'دقيقة' : 'ق'}";
    } else {
      return "${duration.inSeconds} ${duration.inSeconds == 1 ? 'ثانية' : 'ث'}";
    }
  }
}
