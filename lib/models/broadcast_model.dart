import 'package:cloud_firestore/cloud_firestore.dart';


class BroadcastModel{


  final String id;

  final String jastiperId;

  final String title;

  final String area;

  final String deliveryTime;

  final String description;

  final String imageUrl;

  final double latitude;

  final double longitude;

  final int customerCount;

  final bool isActive;

  final DateTime createdAt;



  BroadcastModel({

    required this.id,

    required this.jastiperId,

    required this.title,

    required this.area,

    required this.deliveryTime,

    required this.description,

    required this.imageUrl,

    required this.latitude,

    required this.longitude,

    required this.customerCount,

    required this.isActive,

    required this.createdAt,

  });





  factory BroadcastModel.fromMap(

      String id,

      Map<String,dynamic> data,

      ){

    return BroadcastModel(

      id:id,

      jastiperId:

      data["jastiperId"] ?? "",


      title:

      data["title"] ?? "",


      area:

      data["area"] ?? "",


      deliveryTime:

      data["deliveryTime"] ?? "",


      description:

      data["description"] ?? "",


      imageUrl:

      data["imageUrl"] ?? "",


      latitude:

      (data["latitude"] ?? 0).toDouble(),


      longitude:

      (data["longitude"] ?? 0).toDouble(),


      customerCount:

      data["customerCount"] ?? 0,


      isActive:

      data["isActive"] ?? true,


      createdAt:

      data["createdAt"] is Timestamp

          ?

      (data["createdAt"] as Timestamp).toDate()

          :

      DateTime.now(),


    );


  }





  factory BroadcastModel.fromFirestore(

      DocumentSnapshot doc,

      ){

    return BroadcastModel.fromMap(

      doc.id,

      doc.data() as Map<String,dynamic>,

    );

  }






  Map<String,dynamic>toMap(){


    return{


      "jastiperId":

      jastiperId,


      "title":

      title,


      "area":

      area,


      "deliveryTime":

      deliveryTime,


      "description":

      description,


      "imageUrl":

      imageUrl,


      "latitude":

      latitude,


      "longitude":

      longitude,


      "customerCount":

      customerCount,


      "isActive":

      isActive,


      "createdAt":

      Timestamp.fromDate(

        createdAt,

      ),


    };


  }






  BroadcastModel copyWith({

    String? title,

    String? area,

    String? deliveryTime,

    String? description,

    String? imageUrl,

    bool? isActive,

    int? customerCount,


  }){


    return BroadcastModel(

      id:id,

      jastiperId:

      jastiperId,


      title:

      title ?? this.title,


      area:

      area ?? this.area,


      deliveryTime:

      deliveryTime ?? this.deliveryTime,


      description:

      description ?? this.description,


      imageUrl:

      imageUrl ?? this.imageUrl,


      latitude:

      latitude,


      longitude:

      longitude,


      customerCount:

      customerCount ?? this.customerCount,


      isActive:

      isActive ?? this.isActive,


      createdAt:

      createdAt,


    );


  }


}