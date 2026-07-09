import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/order_model.dart';



class OrderProvider extends ChangeNotifier {



  final FirebaseFirestore firestore =
      FirebaseFirestore.instance;





  String get currentUserId {


    return FirebaseAuth.instance.currentUser?.uid ?? "";


  }







  // ===================================
  // CUSTOMER ORDER
  // ===================================


  Stream<List<OrderModel>> getOrdersByCustomer(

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



      return snapshot.docs.map((doc){



        return OrderModel.fromMap(

          doc.id,

          doc.data(),

        );



      }).toList();



    });



  }







  // kompatibel dengan MyOrderScreen


  Stream<List<OrderModel>> listenCustomerOrders(

      String uid,

      ){



    return getOrdersByCustomer(

      uid,

    );



  }









  // ===================================
  // JASTIPER ORDER
  // ===================================


  Stream<List<OrderModel>> getOrdersByJastiper(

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



      return snapshot.docs.map((doc){



        return OrderModel.fromMap(

          doc.id,

          doc.data(),

        );



      }).toList();



    });



  }









  // ===================================
  // CREATE ORDER
  // ===================================


  Future<void> createOrder(

      OrderModel order,

      ) async {



    await firestore

        .collection("orders")

        .add(

      order.toMap(),

    );



    notifyListeners();



  }









  // ===================================
  // UPDATE HARGA OLEH JASTIPER
  // ===================================


  Future<void> updateOrderPrice(

      String orderId,

      int price,

      ) async {



    await firestore

        .collection("orders")

        .doc(orderId)

        .update({



      "price":

      price,



      "total":

      price,



    });



    notifyListeners();



  }









  // ===================================
  // UPDATE PAYMENT CUSTOMER
  // ===================================


  Future<void> updatePaymentStatus(

      String orderId,

      String status,

      ) async {



    await firestore

        .collection("orders")

        .doc(orderId)

        .update({



      "paymentStatus":

      status,



    });



    notifyListeners();



  }









  // ===================================
  // UPDATE STATUS PESANAN
  // ===================================


  Future<void> updateStatus(

      OrderModel order,

      String status,

      ) async {



    await firestore

        .collection("orders")

        .doc(order.id)

        .update({



      "status":

      status,



    });





    await sendStatusMessage(

      order,

      status,

    );





    notifyListeners();



  }









  // ===================================
  // AUTO CHAT STATUS
  // ===================================


  Future<void> sendStatusMessage(

      OrderModel order,

      String status,

      ) async {



    String message;





    switch(status){



      case "Diproses":



        message =

        "Pesanan anda sedang diproses, mohon menunggu";



        break;







      case "Pengantaran":



        message =

        "Pesanan anda sedang dalam perjalanan";



        break;







      case "Diterima/Selesai":



        message =

        "Pesanan telah selesai diterima. Terima kasih";



        break;







      default:



        message =

        "Status pesanan diperbarui menjadi $status";



    }








    final roomId =

        "${order.customerId}_${order.jastiperId}";







    await firestore

        .collection("messages")

        .add({



      "roomId":

      roomId,



      "senderId":

      order.jastiperId,



      "senderName":

      "Jastiper",



      "message":

      message,



      "createdAt":

      Timestamp.now(),



    });



  }









  // ===================================
  // GET ORDER DETAIL
  // ===================================


  Future<OrderModel?> getOrderById(

      String id,

      ) async {



    final doc =

    await firestore

        .collection("orders")

        .doc(id)

        .get();







    if(!doc.exists){



      return null;



    }







    return OrderModel.fromMap(

      doc.id,

      doc.data()!,

    );



  }









  Future<void> deleteOrder(

      String id,

      ) async {



    await firestore

        .collection("orders")

        .doc(id)

        .delete();



    notifyListeners();



  }



}