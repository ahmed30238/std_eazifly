import 'package:json_annotation/json_annotation.dart';

import '../../../domain/entities/my_programs/get_meeting_url_entity.dart';
part 'get_meeting_url_model.g.dart';

@JsonSerializable(explicitToJson: true)
class GetMeetingUrlModel extends GetMeetingUrlEntity {
  GetMeetingUrlModel();

  factory GetMeetingUrlModel.fromJson(Map<String, dynamic> json) =>
      _$GetMeetingUrlModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetMeetingUrlModelToJson(this);
}
