import 'package:eazifly_student/data/models/chat_model/check_chat_model.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../../data/models/chat_model/get_my_chats_model.dart';

class CheckChatEntity {
  @JsonKey(name: "data")
  CheckChatDataModel? data;
  @JsonKey(name: "status")
  int? status;
  @JsonKey(name: "message")
  String? message;

  CheckChatEntity({this.data, this.status, this.message});
}

class CheckChatData {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "participant1")
  GetMyChatsParticipantModel? participant1;
  @JsonKey(name: "participant2")
  GetMyChatsParticipantModel? participant2;
  @JsonKey(name: "created_at")
  DateTime? createdAt;
  @JsonKey(name: "latest_message")
  CheckChatLatestMessageModel? latestMessage;

  CheckChatData({
    this.id,
    this.participant1,
    this.participant2,
    this.createdAt,
    this.latestMessage,
  });
}

class CheckChatLatestMessage {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "chat_id")
  int? chatId;
  @JsonKey(name: "sender_type")
  String? senderType;
  @JsonKey(name: "message")
  String? message;
  @JsonKey(name: "created_at")
  DateTime? createdAt;

  CheckChatLatestMessage({
    this.id,
    this.chatId,
    this.senderType,
    this.message,
    this.createdAt,
  });
}
