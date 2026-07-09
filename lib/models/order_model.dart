import 'package:cloud_firestore/cloud_firestore.dart';



class OrderModel {



  final String id;


  final String customerId;


  final String customerName;


  final String jastiperId;


  final String broadcastId;



  final String title;


  final String item;



  final int quantity;



  final int price;


  final int total;



  final String area;


  final String deliveryTime;


  final String note;



  final String paymentStatus;



  final String status;



  final DateTime createdAt;







  OrderModel({



    required this.id,



    required this.customerId,



    required this.customerName,



    required this.jastiperId,



    this.broadcastId = "",



    required this.title,



    required this.item,



    required this.quantity,



    required this.price,



    required this.total,



    required this.area,



    required this.deliveryTime,



    required this.note,



    this.paymentStatus = "Belum Bayar",



    this.status = "Menunggu",



    required this.createdAt,



  });









  Map<String,dynamic> toMap(){



    return {



      "customerId":

      customerId,



      "customerName":

      customerName,



      "jastiperId":

      jastiperId,



      "broadcastId":

      broadcastId,



      "title":

      title,



      "item":

      item,



      "quantity":

      quantity,



      "price":

      price,



      "total":

      total,



      "area":

      area,



      "deliveryTime":

      deliveryTime,



      "note":

      note,



      "paymentStatus":

      paymentStatus,



      "status":

      status,



      "createdAt":

      Timestamp.fromDate(createdAt),



    };



  }









  factory OrderModel.fromMap(



      String id,



      Map<String,dynamic> data,



      ){



    return OrderModel(



      id:

      id,



      customerId:

      data["customerId"] ?? "",



      customerName:

      data["customerName"] ?? "",



      jastiperId:

      data["jastiperId"] ?? "",



      broadcastId:

      data["broadcastId"] ?? "",



      title:

      data["title"] ?? "",



      item:

      data["item"] ?? "",



      quantity:

      data["quantity"] ?? 1,



      price:

      data["price"] ?? 0,



      total:

      data["total"] ?? 0,



      area:

      data["area"] ?? "",



      deliveryTime:

      data["deliveryTime"] ?? "",



      note:

      data["note"] ?? "",



      paymentStatus:

      data["paymentStatus"] ?? "Belum Bayar",



      status:

      data["status"] ?? "Menunggu",



      createdAt:



      data["createdAt"] is Timestamp



          ?



      (data["createdAt"] as Timestamp).toDate()



          :



      DateTime.now(),



    );



  }









  OrderModel copyWith({



    int? price,



    int? total,



    String? status,



    String? paymentStatus,



  }){



    return OrderModel(



      id:

      id,



      customerId:

      customerId,



      customerName:

      customerName,



      jastiperId:

      jastiperId,



      broadcastId:

      broadcastId,



      title:

      title,



      item:

      item,



      quantity:

      quantity,



      price:

      price ?? this.price,



      total:

      total ?? this.total,



      area:

      area,



      deliveryTime:

      deliveryTime,



      note:

      note,



      paymentStatus:

      paymentStatus ?? this.paymentStatus,



      status:

      status ?? this.status,



      createdAt:

      createdAt,



    );



  }



}