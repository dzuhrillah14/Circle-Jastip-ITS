import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';


import '../../models/chat_room_model.dart';


import '../customer/private_chat_screen.dart';





class BroadcastRoom extends StatelessWidget {



  const BroadcastRoom({

    super.key,

  });






  @override
  Widget build(BuildContext context) {



    final user =

        FirebaseAuth.instance.currentUser;





    if(user == null){


      return const Scaffold(


        body:

        Center(

          child:

          Text(

            "User tidak ditemukan",

          ),

        ),


      );


    }






    return Scaffold(



      appBar:

      AppBar(



        title:

        const Row(



          children:[



            Icon(

              Icons.campaign,

            ),



            SizedBox(

              width:8,

            ),



            Text(

              "Broadcast Room",

            ),



          ],



        ),



      ),







      body:

      StreamBuilder<QuerySnapshot<Map<String,dynamic>>>(



        stream:

        FirebaseFirestore.instance

            .collection("chatRooms")

            .where(



          "jastiperId",



          isEqualTo:

          user.uid,



        )

            .snapshots(),





        builder:

            (context,snapshot){





          if(snapshot.connectionState ==

              ConnectionState.waiting){



            return const Center(



              child:

              CircularProgressIndicator(),

            );



          }








          if(snapshot.hasError){



            return Center(



              child:

              Text(

                "Error: ${snapshot.error}",

              ),



            );



          }







          final rooms =

          snapshot.data!.docs.map((doc){



            return ChatRoomModel.fromMap(



              doc.id,



              doc.data(),



            );



          }).toList();







          if(rooms.isEmpty){



            return Center(



              child:

              Column(



                mainAxisAlignment:

                MainAxisAlignment.center,



                children:[



                  Icon(

                    Icons.people_outline,

                    size:90,

                    color:

                    Colors.grey.shade400,

                  ),






                  const SizedBox(

                    height:15,

                  ),






                  const Text(



                    "Belum ada customer",



                    style:

                    TextStyle(

                      fontSize:18,

                      fontWeight:

                      FontWeight.bold,

                    ),



                  ),






                  const SizedBox(

                    height:8,

                  ),






                  const Text(



                    "Customer yang order akan muncul disini",



                    style:

                    TextStyle(

                      color:

                      Colors.grey,

                    ),



                  ),





                ],



              ),



            );



          }








          return ListView.builder(



            padding:

            const EdgeInsets.all(16),




            itemCount:

            rooms.length,



            itemBuilder:

                (context,index){





              final room =

              rooms[index];






              return Card(



                elevation:

                4,



                margin:

                const EdgeInsets.only(

                  bottom:14,

                ),





                shape:

                RoundedRectangleBorder(



                  borderRadius:

                  BorderRadius.circular(18),



                ),






                child:

                ListTile(





                  contentPadding:

                  const EdgeInsets.all(12),






                  leading:

                  CircleAvatar(



                    radius:

                    25,



                    child:

                    const Icon(

                      Icons.person,

                    ),



                  ),







                  title:

                  Text(



                    room.customerName.isEmpty

                        ?

                    "Customer"



                        :

                    room.customerName,



                    style:

                    const TextStyle(

                      fontWeight:

                      FontWeight.bold,

                    ),



                  ),





                  subtitle:

                  const Text(

                    "Buka chat customer",

                  ),






                  trailing:

                  const Icon(

                    Icons.chat,

                  ),







                  onTap:(){





                    Navigator.push(



                      context,



                      MaterialPageRoute(



                        builder:

                            (_)=>

                            PrivateChatScreen(



                              roomId:

                              room.id,





                              otherName:



                              room.customerName.isEmpty

                                  ?

                              "Customer"

                                  :

                              room.customerName,



                            ),



                      ),



                    );




                  },



                ),



              );




            },



          );





        },



      ),




    );



  }



}