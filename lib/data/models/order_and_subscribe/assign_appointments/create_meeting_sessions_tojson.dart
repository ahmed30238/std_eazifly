import 'package:eazifly_student/domain/entities/add_weekly_appointments_entity.dart';

class CreateMeetingSessionsToJson {
  final int programId;
  final int instructorId;
  final int userId;
  final int? programContentId;
  final int duration;
  final List<AddWeeklyAppontmentsDatumEntity>? appointments;
  final int? numberOfSessions;
  final int? programGroupId;

  CreateMeetingSessionsToJson({
    required this.programId,
    required this.instructorId,
    required this.duration,
    required this.userId,
    this.programContentId,
    this.appointments,
    this.programGroupId,
    this.numberOfSessions,
  });

  Map<String, dynamic> toJson() {
    if (appointments != null) {
      return {
        'program_id': programId,
        'instructor_id': instructorId,
        'user_id': userId,
        "duration": duration,
        'program_content_id': programContentId,
        "number_of_sessions": numberOfSessions,
        "program_group_id": programGroupId,
        'appointments': appointments?.map((appointment) {
          {
            return {'start': appointment.start, 'end': appointment.end};
          }
        }).toList(),
      };
    } else {
      return {
        'program_id': programId,
        'instructor_id': instructorId,
        'user_id': userId,
        "duration": duration,
        "number_of_sessions": numberOfSessions,
        "program_group_id": programGroupId,
      };
    }
  }
}
