import 'package:flutter/material.dart';


import '../models/chat_model.dart';

import '../services/chat_service.dart';

import '../services/notification_service.dart';





class MessageProvider extends ChangeNotifier {



  final ChatService service =

  ChatService();




  final NotificationService notification =

  NotificationService();







  Stream<List<ChatModel>> messages(

      String roomId,

      ){



    return service.getMessages(

      roomId,

    );


  }







  Stream<List<ChatModel>> allMessages(){



    return service.getAllMessages();



  }








  Future<void> sendMessage(

      ChatModel chat,

      ) async {



    await service.sendMessage(

      chat,

    );




    await notification.chatNotification(

      chat.senderName,

    );




    notifyListeners();



  }




}