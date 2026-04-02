import 'package:eazifly_student/presentation/view/lecture/widgets/dummy_data.dart';
import 'package:eazifly_student/presentation/view/subscription_details_view/widgets/imports.dart';

import '../../../../core/routes/router.dart';

class LectureStats extends StatelessWidget {
  final double? horizontalPadding;
  final List<String>? titleText;
  final List<String>? subtitleText; // البيانات الفعلية من السيرفر
  final LectureStatesEnum status;
  final bool? reJoin;
  final VoidCallback? onRejoinTap;
  final String? timeDiff; // الوقت المتبقي أو المنقضي
  final String? nextLecture; // موعد المحاضرة التالية
  final String? duration; // مدة المحاضرة
  final Color? statusContainerColor;
  final Color? statusTextColor;
  final String? statusLabel;

  const LectureStats({
    super.key,
    this.horizontalPadding,
    this.onRejoinTap,
    required this.status,
    this.titleText,
    this.subtitleText,
    this.reJoin = false,
    this.timeDiff,
    this.nextLecture,
    this.duration,
    this.statusContainerColor,
    this.statusTextColor,
    this.statusLabel,
  });

  // دالة لتنسيق عرض الوقت المتبقي
  String formatTimeDifference(String? timeDiffString) {
    if (timeDiffString == null || timeDiffString.isEmpty) {
      return "غير محدد";
    }

    // إذا كانت البيانات منسقة مسبقاً، أرجعها كما هي
    if (timeDiffString.contains("بعد") ||
        timeDiffString.contains("منذ") ||
        timeDiffString.contains("انتهت") ||
        timeDiffString.contains("/")) {
      return timeDiffString;
    }

    try {
      // محاولة تحويل Duration string إلى format مقروء
      Duration? duration = _parseDuration(timeDiffString);
      if (duration == null) return timeDiffString;

      return formatDuration(duration);
    } catch (e) {
      return timeDiffString;
    }
  }

  Duration? _parseDuration(String durationString) {
    // تحليل duration string مثل "1:30:00" أو "0:45:30"
    try {
      List<String> parts = durationString.split(':');
      if (parts.length >= 3) {
        int hours = int.parse(parts[0]);
        int minutes = int.parse(parts[1]);
        int seconds = int.parse(parts[2]);
        return Duration(hours: hours, minutes: minutes, seconds: seconds);
      }
    } catch (e) {
      return null;
    }
    return null;
  }

  List<String> getSubtitles() {
    if (subtitleText != null && subtitleText!.length >= 3) {
      return subtitleText!;
    }

    // إنشاء قائمة بناءً على البيانات المتاحة
    return [
      nextLecture ?? lectureStatsSubTitles[0],
      duration ?? lectureStatsSubTitles[1],
      formatTimeDifference(
        timeDiff,
      ), // هذا سيتم التعامل معه بشكل خاص في index 2
    ];
  }

  @override
  Widget build(BuildContext context) {
    List<String> subtitles = getSubtitles();

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: horizontalPadding ?? 16.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(
          3,
          (index) => Padding(
            padding: EdgeInsets.symmetric(horizontal: index == 1 ? 8.w : 0),
            child: Container(
              height: 80.h,
              width: 108.w,
              decoration: BoxDecoration(
                borderRadius: 10.cr,
                color: MainColors.onPrimary.withValues(alpha: .04),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Text(
                    titleText?[index] ?? lectureStatsTitle[index],
                    style: MainTextStyle.boldTextStyle(
                      fontSize: 12,
                      color: MainColors.onSurfaceSecondary,
                    ),
                  ),
                  if (index == 2) ...{
                    if (reJoin == true) ...{
                      InkWell(
                        onTap: onRejoinTap,
                        child: TextedContainer(
                          text: "اعادة دخول",
                          containerColor: MainColors.surface,
                          width: 88.w,
                          height: 26.h,
                          textColor: MainColors.primary,
                        ),
                      ),
                    } else ...{
                      LectureStates(
                        state: status,
                        customText: statusLabel,
                        containerColor: statusContainerColor,
                        textColor: statusTextColor,
                      ),
                    },
                  } else ...{
                    Text(
                      subtitles[index],
                      style: MainTextStyle.boldTextStyle(
                        fontSize: 14,
                        color: MainColors.onSecondary,
                      ),
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  },
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

enum LectureStatesEnum {
  pending(requestValue: "pending"),
  started(requestValue: "started"),
  ended(requestValue: "ended"),
  finished(requestValue: "finished"),
  missed(requestValue: "missed"),
  canceled(requestValue: "cancelled");

  final String requestValue;

  const LectureStatesEnum({required this.requestValue});

  String localizedTitle() {
    var lang = navKey.currentContext?.loc!;
    if (lang == null) return requestValue;

    switch (this) {
      case LectureStatesEnum.pending:
        return lang.pending;
      case LectureStatesEnum.started:
        return lang.started;
      case LectureStatesEnum.ended:
        return lang.ended;
      case LectureStatesEnum.finished:
        return lang.finished;
      case LectureStatesEnum.missed:
        return lang.missed;
      case LectureStatesEnum.canceled:
        return lang.canceled;
    }
  }
}

class LectureStates extends StatelessWidget {
  final LectureStatesEnum state;
  final String? customText;
  final String? text;
  final Color? containerColor;
  final Color? textColor;

  const LectureStates({
    super.key,
    required this.state,
    this.customText,
    this.text,
    this.containerColor,
    this.textColor,
  });

  String getStateText() {
    if (customText != null && customText!.isNotEmpty) {
      return customText!;
    }

    switch (state) {
      case LectureStatesEnum.started:
        return "جارية الآن";
      case LectureStatesEnum.pending:
        return "مجدولة";
      case LectureStatesEnum.ended:
        return "انتهت";
      case LectureStatesEnum.missed:
        return "فائتة";
      case LectureStatesEnum.finished:
        return "انتهت";
      case LectureStatesEnum.canceled:
        return "ملغية";
    }
  }

  Color getContainerColor() {
    switch (state) {
      case LectureStatesEnum.started:
        return MainColors.onSuccess;

      case LectureStatesEnum.pending:
        return MainColors.primaryLight;

      case LectureStatesEnum.finished:
      case LectureStatesEnum.ended:
        return MainColors.surfaceVariant;

      case LectureStatesEnum.missed:
        return MainColors.warning.withValues(alpha: .15);

      case LectureStatesEnum.canceled:
        return MainColors.onError;
    }
  }

  Color getTextColor() {
    switch (state) {
      case LectureStatesEnum.started:
        return MainColors.success;

      case LectureStatesEnum.pending:
        return MainColors.primary;

      case LectureStatesEnum.finished:
      case LectureStatesEnum.ended:
        return MainColors.onSurface;

      case LectureStatesEnum.missed:
        return MainColors.warning;

      case LectureStatesEnum.canceled:
        return MainColors.error;
    }
  }

  @override
  Widget build(BuildContext context) {
    return TextedContainer(
      text: text ?? getStateText(),
      height: 28.h,
      width: 83.w,
      fontSize: 12,
      radius: 16.r,
      containerColor: containerColor ?? getContainerColor(),
      textColor: textColor ?? getTextColor(),
    );
  }
}
