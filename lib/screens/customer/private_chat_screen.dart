import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:provider/provider.dart';


import '../../models/chat_model.dart';
import '../../providers/message_provider.dart';





class PrivateChatScreen extends StatefulWidget {


  final String roomId;


  final String otherName;




  const PrivateChatScreen({


    super.key,


    required this.roomId,


    required this.otherName,


  });







  @override
  State<PrivateChatScreen> createState() =>
      _PrivateChatScreenState();

}








class _PrivateChatScreenState
    extends State<PrivateChatScreen> {



  final TextEditingController controller =

  TextEditingController();



  final ScrollController scrollController =

  ScrollController();






  Future<void> sendMessage() async {



    final text =

    controller.text.trim();





    if(text.isEmpty){

      return;

    }






    final user =

        FirebaseAuth.instance.currentUser;





    if(user == null){

      return;

    }







    final message = ChatModel(



      id:"",



      roomId:

      widget.roomId,



      senderId:

      user.uid,



      senderName:

      user.email ?? "User",



      message:

      text,



      createdAt:

      DateTime.now(),



    );







    await context

        .read<MessageProvider>()

        .sendMessage(

      message,

    );






    controller.clear();






    Future.delayed(

      const Duration(milliseconds:200),

          (){


        if(scrollController.hasClients){


          scrollController.animateTo(



            scrollController.position.maxScrollExtent,



            duration:

            const Duration(

              milliseconds:300,

            ),



            curve:

            Curves.easeOut,



          );


        }



      },


    );




  }









  @override
  Widget build(BuildContext context){



    final uid =

        FirebaseAuth.instance.currentUser?.uid;





    return Scaffold(



      appBar:

      AppBar(



        title:

        Row(



          children:[



            const CircleAvatar(



              child:

              Icon(

                Icons.person,

              ),



            ),





            const SizedBox(

              width:10,

            ),





            Text(

              widget.otherName,

            ),



          ],



        ),



      ),






      body:

      Column(



        children:[





          Expanded(



            child:

            StreamBuilder<List<ChatModel>>(



              stream:

              context

                  .read<MessageProvider>()

                  .messages(

                widget.roomId,

              ),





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

                      "Error chat: ${snapshot.error}",

                    ),

                  );



                }






                final messages =

                    snapshot.data ?? [];






                WidgetsBinding.instance

                    .addPostFrameCallback((_) {



                  if(scrollController.hasClients){



                    scrollController.jumpTo(

                      scrollController.position.maxScrollExtent,

                    );



                  }



                });







                if(messages.isEmpty){



                  return const Center(



                    child:

                    Text(

                      "Belum ada pesan",

                    ),



                  );



                }







                return ListView.builder(



                  controller:

                  scrollController,



                  padding:

                  const EdgeInsets.all(16),



                  itemCount:

                  messages.length,



                  itemBuilder:

                      (context,index){





                    final item =

                    messages[index];






                    final isMe =

                        item.senderId == uid;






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

                          bottom:10,

                        ),




                        padding:

                        const EdgeInsets.all(12),





                        constraints:

                        const BoxConstraints(

                          maxWidth:280,

                        ),





                        decoration:

                        BoxDecoration(



                          color:



                          isMe

                              ?

                          Colors.blue.shade200

                              :

                          Colors.grey.shade300,





                          borderRadius:

                          BorderRadius.circular(18),



                        ),






                        child:

                        Column(



                          crossAxisAlignment:

                          CrossAxisAlignment.start,



                          children:[



                            Text(



                              item.senderName,



                              style:

                              const TextStyle(

                                fontSize:11,

                                fontWeight:

                                FontWeight.bold,

                              ),



                            ),






                            const SizedBox(

                              height:5,

                            ),






                            Text(

                              item.message,

                            ),



                          ],



                        ),



                      ),




                    );




                  },



                );



              },



            ),



          ),








          SafeArea(



            child:

            Container(



              padding:

              const EdgeInsets.all(8),




              child:

              Row(



                children:[





                  Expanded(



                    child:

                    TextField(



                      controller:

                      controller,



                      decoration:

                      InputDecoration(



                        hintText:

                        "Tulis pesan...",



                        border:

                        OutlineInputBorder(



                          borderRadius:

                          BorderRadius.circular(20),



                        ),



                      ),



                    ),



                  ),






                  const SizedBox(

                    width:8,

                  ),






                  CircleAvatar(



                    child:

                    IconButton(



                      onPressed:

                      sendMessage,



                      icon:

                      const Icon(

                        Icons.send,

                      ),



                    ),



                  ),





                ],



              ),



            ),



          ),





        ],



      ),





    );



  }







  @override
  void dispose(){



    controller.dispose();


    scrollController.dispose();



    super.dispose();



  }



}