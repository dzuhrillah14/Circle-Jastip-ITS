import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class PresenceService {
  final FirebaseFirestore firestore=FirebaseFirestore.instance;
  final FirebaseAuth auth=FirebaseAuth.instance;

  Future<void> joinRoom(String broadcastId) async{
    final user=auth.currentUser;
    if(user==null)return;

    await firestore
        .collection("broadcasts")
        .doc(broadcastId)
        .collection("onlineUsers")
        .doc(user.uid)
        .set({
      "userId":user.uid,
      "joinedAt":FieldValue.serverTimestamp(),
    });
  }

  Future<void> leaveRoom(String broadcastId) async{
    final user=auth.currentUser;
    if(user==null)return;

    await firestore
        .collection("broadcasts")
        .doc(broadcastId)
        .collection("onlineUsers")
        .doc(user.uid)
        .delete();
  }

  Stream<int> onlineCount(String broadcastId){

    return firestore
        .collection("broadcasts")
        .doc(broadcastId)
        .collection("onlineUsers")
        .snapshots()
        .map((snapshot){

      return snapshot.docs.length;

    });
  }
}