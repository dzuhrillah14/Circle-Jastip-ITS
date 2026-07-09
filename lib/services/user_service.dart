import 'package:cloud_firestore/cloud_firestore.dart';

class UserService{
  final FirebaseFirestore firestore=FirebaseFirestore.instance;

  Future<void> createUser({
    required String uid,
    required String name,
    required String email,
    required String role,
  })async{
    await firestore.collection("users").doc(uid).set({
      "uid":uid,
      "name":name,
      "email":email,
      "role":role,
      "photoUrl":"",
      "createdAt":Timestamp.now(),
    });
  }

  Stream<DocumentSnapshot<Map<String,dynamic>>> getUser(
      String uid,
      ){
    return firestore
        .collection("users")
        .doc(uid)
        .snapshots();
  }

  Future<Map<String,dynamic>> getUserData(
      String uid,
      )async{
    final doc=await firestore
        .collection("users")
        .doc(uid)
        .get();

    return doc.data()??{};
  }

  Future<void> updateUser(
      String uid,
      Map<String,dynamic> data,
      )async{
    await firestore
        .collection("users")
        .doc(uid)
        .update(data);
  }
}