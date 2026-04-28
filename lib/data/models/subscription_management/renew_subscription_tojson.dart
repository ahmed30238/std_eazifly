class RenewSubscriptionTojson {
  final List<int> programId;
  final List<int> planId;

  final List<int> studentNumber;
  final String code;
  final String? image;

  RenewSubscriptionTojson({
    required this.programId,
    required this.planId,

    required this.studentNumber,
    required this.code,
    this.image,
  });

  Map<String, dynamic> toJson() {
    return {
      'program_id': programId,
      'plan_id': planId,

      'student_number': studentNumber,
      'code': code,
      'image': image,
    };
  }
}
