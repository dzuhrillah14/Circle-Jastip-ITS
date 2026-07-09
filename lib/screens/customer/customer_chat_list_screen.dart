import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';


import '../../models/chat_room_model.dart';

import 'private_chat_screen.dart';





class CustomerChatListScreen extends StatelessWidget {



  const CustomerChatListScreen({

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

              Icons.chat,

            ),



            SizedBox(

              width:8,

            ),



            Text(

              "Chat Jastiper",

            ),



          ],



        ),



      ),







      body:

      StreamBuilder<

          QuerySnapshot<Map<String,dynamic>>

      >(



        stream:



        FirebaseFirestore.instance

            .collection(

            "chatRooms"

        )

            .where(



          "customerId",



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



                    Icons.chat_bubble_outline,



                    size:

                    90,



                    color:

                    Colors.grey.shade400,



                  ),






                  const SizedBox(

                    height:15,

                  ),





                  const Text(



                    "Belum ada chat",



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



                    "Chat muncul setelah customer membuat order",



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

                    26,



                    child:

                    const Icon(

                      Icons.person,

                      size:28,

                    ),



                  ),







                  title:

                  Text(



                    room.jastiperName.isEmpty

                        ?

                    "Jastiper"



                        :

                    room.jastiperName,



                    style:

                    const TextStyle(



                      fontWeight:

                      FontWeight.bold,



                      fontSize:17,



                    ),



                  ),






                  subtitle:

                  const Text(

                    "Klik untuk chat",

                  ),






                  trailing:

                  const Icon(

                    Icons.arrow_forward_ios,

                    size:18,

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



                              room.jastiperName.isEmpty

                                  ?

                              "Jastiper"

                                  :

                              room.jastiperName,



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