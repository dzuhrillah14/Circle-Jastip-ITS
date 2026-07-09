import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../../widgets/quick_reply.dart';


class ChatScreen extends StatefulWidget {

  final String receiverId;
  final String receiverName;


  const ChatScreen({
    super.key,
    required this.receiverId,
    required this.receiverName,
  });


  @override
  State<ChatScreen> createState() =>
      _ChatScreenState();

}



class _ChatScreenState extends State<ChatScreen> {


  final TextEditingController messageController =
  TextEditingController();


  final FirebaseFirestore firestore =
      FirebaseFirestore.instance;


  final FirebaseAuth auth =
      FirebaseAuth.instance;




  Future<void> sendMessage() async {

    final text =
    messageController.text.trim();


    if(text.isEmpty){
      return;
    }


    final user =
        auth.currentUser;


    if(user == null){
      return;
    }


    await firestore
        .collection("messages")
        .add({

      "senderId":
      user.uid,


      "receiverId":
      widget.receiverId,


      "text":
      text,


      "timestamp":
      FieldValue.serverTimestamp(),


    });



    messageController.clear();

  }




  @override
  Widget build(BuildContext context) {

    final currentUser =
        auth.currentUser;


    return Scaffold(

      appBar: AppBar(

        title:
        Text(widget.receiverName),

      ),


      body:
      Column(

        children: [


          Expanded(

            child:

            StreamBuilder<QuerySnapshot>(

              stream:

              firestore
                  .collection("messages")

                  .orderBy(
                  "timestamp",
                  descending: false
              )

                  .snapshots(),


              builder:
                  (context,snapshot){


                if(!snapshot.hasData){

                  return const Center(

                    child:
                    CircularProgressIndicator(),

                  );

                }



                final messages =
                snapshot.data!.docs.where((doc){


                  final data =
                  doc.data()
                  as Map<String,dynamic>;



                  return

                    (

                        data["senderId"]
                            ==
                            currentUser!.uid

                            &&

                            data["receiverId"]
                                ==
                                widget.receiverId

                    )

                        ||

                        (

                            data["senderId"]
                                ==
                                widget.receiverId

                                &&

                                data["receiverId"]
                                    ==
                                    currentUser.uid

                        );


                }).toList();




                return ListView.builder(

                  padding:
                  const EdgeInsets.all(15),


                  itemCount:
                  messages.length,


                  itemBuilder:
                      (context,index){


                    final data =
                    messages[index].data()
                    as Map<String,dynamic>;



                    final isMe =
                        data["senderId"]
                            ==
                            currentUser!.uid;



                    return Align(

                      alignment:

                      isMe

                          ?

                      Alignment.centerRight

                          :

                      Alignment.centerLeft,



                      child:
                      Container(

                        margin:
                        const EdgeInsets.only(
                            bottom:10
                        ),


                        padding:
                        const EdgeInsets.all(12),


                        decoration:

                        BoxDecoration(

                          color:

                          isMe

                              ?
                          Colors.blue

                              :
                          Colors.grey.shade300,


                          borderRadius:
                          BorderRadius.circular(12),

                        ),



                        child:
                        Text(

                          data["text"],


                          style:

                          TextStyle(

                            color:

                            isMe

                                ?
                            Colors.white

                                :
                            Colors.black,

                          ),

                        ),

                      ),

                    );

                  },

                );


              },

            ),

          ),



          Padding(

            padding:
            const EdgeInsets.all(8),


            child:

            QuickReply(

              onSelected:
                  (message){


                setState(() {

                  messageController.text =
                      message;

                });


              },

            ),

          ),




          Padding(

            padding:
            const EdgeInsets.all(8),


            child:

            Row(

              children: [


                Expanded(

                  child:

                  TextField(

                    controller:
                    messageController,


                    decoration:

                    const InputDecoration(

                      hintText:
                      "Tulis pesan...",


                    ),

                  ),

                ),



                IconButton(

                  onPressed:
                  sendMessage,


                  icon:
                  const Icon(
                    Icons.send,
                  ),

                ),

              ],

            ),

          ),



        ],

      ),

    );

  }

}