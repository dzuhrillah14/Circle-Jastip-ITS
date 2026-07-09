class ChatHelper{

  static String createRoomId(
      String user1,
      String user2,
      ){

    if(user1.isEmpty||user2.isEmpty){
      return "";
    }

    final ids=[
      user1,
      user2,
    ];

    ids.sort();

    return ids.join("_");

  }

}