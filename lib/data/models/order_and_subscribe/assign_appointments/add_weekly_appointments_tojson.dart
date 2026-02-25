class AddWeeklyAppointmentsToJson {
  final String startDate;
  final int subscriptionId;
  final int instructorId;
  final List<AppointmentData> appointments;

  AddWeeklyAppointmentsToJson({
    required this.startDate,
    required this.appointments,
    required this.subscriptionId,
    required this.instructorId,
  });

  Map<String, dynamic> toJson() {
    return {
      "subscription_id": subscriptionId,
      "instructor_id": instructorId,
      'start_date': startDate,
      'appointments': appointments.map((e) => e.toJson()).toList(),
    };
  }
}

class AppointmentData {
  final String day;
  final String time;

  AppointmentData({required this.day, required this.time});

  Map<String, dynamic> toJson() {
    return {
      "day": day,
      "time": time,
    };
  }
}