import 'package:eazifly_student/data/models/order_and_subscribe/assign_appointments/add_weekly_appointments_model.dart';
import 'package:json_annotation/json_annotation.dart';

class AddWeeklyAppointmentsEntity {
  @JsonKey(name: "data")
  List<AddWeeklyAppontmentsDatumModel>? data;

  @JsonKey(name: "status")
  int? status;

  @JsonKey(name: "message")
  String? message;

  AddWeeklyAppointmentsEntity({this.data, this.status, this.message});
}

class AddWeeklyAppointmentsDatumEntity {
  @JsonKey(name: "start")
  DateTime? start;

  @JsonKey(name: "end")
  DateTime? end;

  AddWeeklyAppointmentsDatumEntity({this.start, this.end});
}
