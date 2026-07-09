import 'package:cloud_firestore/cloud_firestore.dart';

class PaymentModel{
  final String id;
  final String orderId;
  final String customerId;
  final String method;
  final String proofUrl;
  final String status;
  final DateTime createdAt;

  PaymentModel({
    required this.id,
    required this.orderId,
    required this.customerId,
    required this.method,
    required this.proofUrl,
    required this.status,
    required this.createdAt,
  });

  factory PaymentModel.fromMap(String id,Map<String,dynamic> data){
    return PaymentModel(
      id:id,
      orderId:data["orderId"]??"",
      customerId:data["customerId"]??"",
      method:data["method"]??"",
      proofUrl:data["proofUrl"]??"",
      status:data["status"]??"Menunggu",
      createdAt:data["createdAt"] is Timestamp
          ?(data["createdAt"] as Timestamp).toDate()
          :DateTime.now(),
    );
  }

  Map<String,dynamic> toMap(){
    return {
      "orderId":orderId,
      "customerId":customerId,
      "method":method,
      "proofUrl":proofUrl,
      "status":status,
      "createdAt":Timestamp.fromDate(createdAt),
    };
  }
}