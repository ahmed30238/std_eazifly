import 'package:intl/intl.dart';

import '../order_and_subscribe/assign_appointments/add_weekly_appointments_tojson.dart';

class ChangeInstructorTojson {
  final List<int> reasonToChangeInstructorIds;
  final int instructorId;
  final int userSubscriptionId;
  final List<AppointmentData> appointments;

  ChangeInstructorTojson({
    required this.reasonToChangeInstructorIds,
    required this.instructorId,
    required this.userSubscriptionId,
    required this.appointments,
  });

  Map<String, dynamic> toJson() {
    return {
      'reason_to_change_instructor_ids': reasonToChangeInstructorIds,
      'instructor_id': instructorId,
      'user_subscription_id': userSubscriptionId,
      'appointments': appointments
          .map((appointment) => appointment.toJson())
          .toList(),
    };
  }
}

final DateFormat formatter = DateFormat('yyyy-MM-dd HH:mm:ss');
