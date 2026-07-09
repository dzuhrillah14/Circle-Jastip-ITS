import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/order_model.dart';
import '../models/broadcast_model.dart';
import '../models/user_model.dart';



class FirestoreService {



  final FirebaseFirestore firestore =
      FirebaseFirestore.instance;





  // =========================
  // USER
  // =========================



  Future<UserModel?> getUser(

      String uid,

      ) async {



    final doc = await firestore
        .collection("users")
        .doc(uid)
        .get();




    if(!doc.exists){

      return null;

    }



    return UserModel.fromMap(

      doc.id,

      doc.data()!,

    );



  }







  Future<String?> getUserRole(

      String uid,

      ) async {



    final doc = await firestore
        .collection("users")
        .doc(uid)
        .get();



    if(!doc.exists){

      return null;

    }



    return doc.data()?["role"];



  }








  // =========================
  // BROADCAST
  // =========================



  Future<void> addBroadcast(

      BroadcastModel broadcast,

      ) async {



    await firestore
        .collection("broadcasts")
        .add(

      broadcast.toMap(),

    );



  }







  Stream<List<BroadcastModel>> getBroadcasts(){


    return firestore
        .collection("broadcasts")
        .snapshots()
        .map((snapshot){



      return snapshot.docs.map((doc){



        return BroadcastModel.fromMap(

          doc.id,

          doc.data(),

        );



      }).toList();



    });



  }








  Stream<List<BroadcastModel>> getMyBroadcasts(

      String uid,

      ){



    return firestore
        .collection("broadcasts")
        .where(

      "jastiperId",

      isEqualTo: uid,

    )
        .snapshots()
        .map((snapshot){



      return snapshot.docs.map((doc){


        return BroadcastModel.fromMap(

          doc.id,

          doc.data(),

        );



      }).toList();



    });



  }







  Future<void> updateBroadcast(

      String id,

      BroadcastModel broadcast,

      ) async {



    await firestore
        .collection("broadcasts")
        .doc(id)
        .update(

      broadcast.toMap(),

    );



  }







  Future<void> deleteBroadcast(

      String id,

      ) async {



    await firestore
        .collection("broadcasts")
        .doc(id)
        .delete();



  }








  // =========================
  // ORDER
  // =========================





  Future<void> addOrder(

      OrderModel order,

      ) async {



    await firestore
        .collection("orders")
        .add(

      order.toMap(),

    );



  }







  Stream<List<OrderModel>> getCustomerOrders(

      String uid,

      ){



    return firestore
        .collection("orders")
        .where(

      "customerId",

      isEqualTo: uid,

    )
        .snapshots()
        .map((snapshot){



      final result = snapshot.docs.map((doc){



        return OrderModel.fromMap(

          doc.id,

          doc.data(),

        );



      }).toList();





      result.sort(

            (a,b)=>

            b.createdAt.compareTo(

              a.createdAt,

            ),

      );




      return result;



    });



  }







  Stream<List<OrderModel>> getJastiperOrders(

      String uid,

      ){



    return firestore
        .collection("orders")
        .where(

      "jastiperId",

      isEqualTo: uid,

    )
        .snapshots()
        .map((snapshot){



      final result = snapshot.docs.map((doc){



        return OrderModel.fromMap(

          doc.id,

          doc.data(),

        );



      }).toList();





      result.sort(

            (a,b)=>

            b.createdAt.compareTo(

              a.createdAt,

            ),

      );




      return result;



    });



  }







  Future<void> updateOrderStatus(

      String id,

      String status,

      ) async {



    await firestore
        .collection("orders")
        .doc(id)
        .update({


      "status":

      status,



    });



  }







  Future<void> updateOrderPaymentStatus(

      String id,

      String paymentStatus,

      ) async {



    await firestore
        .collection("orders")
        .doc(id)
        .update({


      "paymentStatus":

      paymentStatus,



    });



  }









  // =========================
  // CHAT ROOM
  // =========================




  Future<void> createChatRoom({

    required String customerId,

    required String customerName,

    required String jastiperId,

    required String jastiperName,

    required String broadcastId,

  }) async {



    final roomId =

        "${customerId}_$jastiperId";




    await firestore
        .collection("chatRooms")
        .doc(roomId)
        .set({



      "customerId":

      customerId,



      "customerName":

      customerName,



      "jastiperId":

      jastiperId,



      "jastiperName":

      jastiperName,



      "broadcastId":

      broadcastId,



      "createdAt":

      Timestamp.now(),



    },

        SetOptions(

          merge:true,

        )

    );



  }







  Stream<QuerySnapshot<Map<String,dynamic>>>

  getCustomerChatRooms(

      String uid,

      ){



    return firestore
        .collection("chatRooms")
        .where(

      "customerId",

      isEqualTo: uid,

    )
        .snapshots();



  }







  Stream<QuerySnapshot<Map<String,dynamic>>>

  getJastiperChatRooms(

      String uid,

      ){



    return firestore
        .collection("chatRooms")
        .where(

      "jastiperId",

      isEqualTo: uid,

    )
        .snapshots();



  }





}