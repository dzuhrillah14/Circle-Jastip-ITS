import 'package:flutter/material.dart';

import '../models/broadcast_model.dart';
import '../services/firestore_service.dart';



class BroadcastProvider extends ChangeNotifier {


  final FirestoreService service =
  FirestoreService();




  Stream<List<BroadcastModel>> broadcasts(){


    return service.getBroadcasts();


  }






  Stream<List<BroadcastModel>> listenMyBroadcast(

      String uid,

      ){


    return service.getMyBroadcasts(

      uid,

    );


  }







  // alias agar kode lama tetap jalan

  Stream<List<BroadcastModel>> myBroadcasts(

      String uid,

      ){


    return listenMyBroadcast(

      uid,

    );


  }







  Future<void> addBroadcast(

      BroadcastModel broadcast,

      ) async {



    await service.addBroadcast(

      broadcast,

    );



    notifyListeners();



  }








  Future<void> updateBroadcast(

      String id,

      BroadcastModel broadcast,

      ) async {



    await service.updateBroadcast(

      id,

      broadcast,

    );



    notifyListeners();



  }








  Future<void> deleteBroadcast(

      String id,

      ) async {



    await service.deleteBroadcast(

      id,

    );



    notifyListeners();



  }



}