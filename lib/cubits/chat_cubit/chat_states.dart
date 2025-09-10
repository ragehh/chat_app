part of 'chat_cubit.dart';

abstract class ChatStates {}

class ChatInitial extends ChatStates {}

class ChatSuccess extends ChatStates {
  List<MessageModel> messages;

  ChatSuccess({required this.messages});
}
