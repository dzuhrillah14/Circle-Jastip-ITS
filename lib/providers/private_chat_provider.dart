import 'package:flutter/material.dart';
import '../models/private_chat_model.dart';
import '../services/private_chat_service.dart';

class PrivateChatProvider extends ChangeNotifier{

  final PrivateChatService service=
  PrivateChatService();


  Stream<List<PrivateChatModel>> messages(
      String roomId,
      ){

    return service.getMessages(
      roomId,
    );

  }


  Future<void> sendMessage(
      PrivateChatModel message,
      )async{

    await service.sendMessage(
      message,
    );

  }

}