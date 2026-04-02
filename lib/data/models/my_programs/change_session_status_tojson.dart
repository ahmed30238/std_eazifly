class ChangeSessionStatusToJson {
  final int sessionId;

  ChangeSessionStatusToJson({required this.sessionId});

  Map<String, dynamic> toJson() {
    return {'session_id': sessionId};
  }
}
