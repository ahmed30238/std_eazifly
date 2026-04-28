import 'package:intl/intl.dart';

class CreateMeetingSessionsToJson {
  final int subscriptionId;
  final int instructorId;
  final int userId;
  final List<MeetingAppointment> appointments;

  CreateMeetingSessionsToJson({
    required this.subscriptionId,
    required this.instructorId,
    required this.userId,
    required this.appointments,
  });

  Map<String, dynamic> toJson() {
    return {
      'subscription_id': subscriptionId,
      'instructor_id': instructorId,
      'user_id': userId,
      'start_date': DateFormat('yyyy-MM-dd').format(DateTime.now()),
      'appointments': appointments.map((e) => e.toJson()).toList(),
    };
  }
}

class MeetingAppointment {
  final String day;
  final String time;

  MeetingAppointment({required this.day, required this.time});

  Map<String, dynamic> toJson() => {'day': day, 'time': time};
}
