import 'add_weekly_appointments_tojson.dart';

class GetInstructorsTojson {
  final int programId;
  final int userId;
  final int subscriptionId;
  final List<AppointmentData> appointments;

  GetInstructorsTojson({
    required this.programId,
    required this.appointments,
    required this.userId,
    required this.subscriptionId,
  });

  Map<String, dynamic> toJson() {
    return {
      "user_id": userId,
      "subscription_id": subscriptionId,
      'program_id': programId,
      'appointments': appointments.map((e) => e.toJson()).toList(),
    };
  }
}
