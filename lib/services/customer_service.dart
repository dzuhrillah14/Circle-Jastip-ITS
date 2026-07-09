import 'package:cloud_firestore/cloud_firestore.dart';

class CustomerService{
  final FirebaseFirestore firestore=FirebaseFirestore.instance;

  Future<Map<String,dynamic>> getCustomer(
      String uid,
      )async{

    final doc=await firestore
        .collection("users")
        .doc(uid)
        .get();

    if(doc.exists){
      return doc.data()??{};
    }

    return {};
  }

  Stream<DocumentSnapshot<Map<String,dynamic>>> streamCustomer(
      String uid,
      ){

    return firestore
        .collection("users")
        .doc(uid)
        .snapshots();

  }

  Future<void> updateCustomer(
      String uid,
      Map<String,dynamic> data,
      )async{

    await firestore
        .collection("users")
        .doc(uid)
        .update(data);

  }
}