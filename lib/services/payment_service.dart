import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/payment_model.dart';

class PaymentService{
  final FirebaseFirestore firestore=FirebaseFirestore.instance;

  Stream<List<PaymentModel>> getPayments(String userId){
    return firestore.collection("payments")
        .where(
      "jastiperId",
      isEqualTo:userId,
    )
        .orderBy(
      "createdAt",
      descending:true,
    )
        .snapshots()
        .map((snapshot){
      return snapshot.docs.map((doc){
        return PaymentModel.fromMap(
          doc.id,
          doc.data(),
        );
      }).toList();
    });
  }

  Stream<List<PaymentModel>> getCustomerPayments(String userId){
    return firestore.collection("payments")
        .where(
      "customerId",
      isEqualTo:userId,
    )
        .orderBy(
      "createdAt",
      descending:true,
    )
        .snapshots()
        .map((snapshot){
      return snapshot.docs.map((doc){
        return PaymentModel.fromMap(
          doc.id,
          doc.data(),
        );
      }).toList();
    });
  }

  Future<void> addPayment(
      PaymentModel payment,
      )async{

    await firestore.collection("payments")
        .add(
      payment.toMap(),
    );

  }

  Future<void> updatePaymentStatus(
      String id,
      String status,
      )async{

    await firestore.collection("payments")
        .doc(id)
        .update({
      "status":status,
    });

  }

  Stream<PaymentModel?> getPaymentByOrder(
      String orderId,
      ){

    return firestore.collection("payments")
        .where(
      "orderId",
      isEqualTo:orderId,
    )
        .limit(1)
        .snapshots()
        .map((snapshot){

      if(snapshot.docs.isEmpty){
        return null;
      }

      final doc=snapshot.docs.first;

      return PaymentModel.fromMap(
        doc.id,
        doc.data(),
      );

    });

  }

  Future<void> deletePayment(
      String id,
      )async{

    await firestore.collection("payments")
        .doc(id)
        .delete();

  }

}