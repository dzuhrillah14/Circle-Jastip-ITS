import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/broadcast_model.dart';
import '../../providers/broadcast_provider.dart';

import 'edit_broadcast.dart';



class BroadcastListScreen extends StatelessWidget{

  const BroadcastListScreen({super.key});



  @override
  Widget build(BuildContext context){


    final user =
        FirebaseAuth.instance.currentUser;



    return Scaffold(

      appBar:AppBar(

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
              "Broadcast Saya",
            ),

          ],

        ),

      ),



      body:

      user==null

          ?

      const Center(

        child:

        Text(
          "User tidak ditemukan",
        ),

      )



          :

      StreamBuilder<List<BroadcastModel>>(



        stream:

        context
            .read<BroadcastProvider>()
            .listenMyBroadcast(

          user.uid,

        ),



        builder:(context,snapshot){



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




          final data =
              snapshot.data ?? [];



          if(data.isEmpty){


            return const Center(

              child:

              Column(

                mainAxisAlignment:
                MainAxisAlignment.center,


                children:[


                  Icon(

                    Icons.inventory_2_outlined,

                    size:80,

                  ),


                  SizedBox(
                    height:15,
                  ),


                  Text(
                    "Belum ada broadcast",
                  ),



                ],

              ),


            );


          }




          return ListView.builder(

            padding:

            const EdgeInsets.all(16),



            itemCount:

            data.length,



            itemBuilder:(context,index){


              final item =
              data[index];



              return _broadcastCard(

                context,

                item,

              );


            },


          );



        },



      ),



    );



  }







  Widget _broadcastCard(

      BuildContext context,

      BroadcastModel item,

      ){



    return Card(

      margin:

      const EdgeInsets.only(
        bottom:16,
      ),



      elevation:5,


      shape:

      RoundedRectangleBorder(

        borderRadius:
        BorderRadius.circular(20),

      ),



      child:

      Padding(

        padding:

        const EdgeInsets.all(16),


        child:

        Column(

          crossAxisAlignment:

          CrossAxisAlignment.start,


          children:[




            if(item.imageUrl.isNotEmpty)

              ClipRRect(

                borderRadius:

                BorderRadius.circular(15),


                child:

                Image.network(

                  item.imageUrl,

                  height:160,

                  width:
                  double.infinity,

                  fit:
                  BoxFit.cover,


                ),

              ),




            const SizedBox(
              height:12,
            ),




            Row(

              children:[


                Expanded(

                  child:

                  Text(

                    item.title,

                    style:

                    const TextStyle(

                      fontSize:20,

                      fontWeight:
                      FontWeight.bold,

                    ),

                  ),

                ),



                Container(

                  padding:

                  const EdgeInsets.symmetric(

                    horizontal:10,

                    vertical:5,

                  ),


                  decoration:

                  BoxDecoration(

                    color:

                    item.isActive

                        ?

                    Colors.green

                        :

                    Colors.grey,


                    borderRadius:

                    BorderRadius.circular(20),

                  ),



                  child:

                  Text(

                    item.isActive

                        ?

                    "Aktif"

                        :

                    "Nonaktif",

                    style:

                    const TextStyle(

                      color:
                      Colors.white,

                      fontSize:12,

                    ),

                  ),



                ),



              ],



            ),





            const SizedBox(
              height:10,
            ),




            Text(

              "📍 Area : ${item.area}",

            ),



            Text(

              "🕒 Pengantaran : ${item.deliveryTime}",

            ),



            Text(

              "👥 Customer : ${item.customerCount}",

            ),



            const SizedBox(
              height:10,
            ),



            Text(

              item.description,

              maxLines:3,

              overflow:

              TextOverflow.ellipsis,

            ),





            const SizedBox(
              height:15,
            ),





            Row(

              children:[



                Expanded(

                  child:

                  OutlinedButton.icon(

                    onPressed:(){


                      Navigator.push(

                        context,

                        MaterialPageRoute(

                          builder:(_)=>

                              EditBroadcast(

                                broadcast:item,

                              ),

                        ),

                      );



                    },



                    icon:

                    const Icon(
                      Icons.edit,
                    ),



                    label:

                    const Text(
                      "Edit",
                    ),



                  ),

                ),





                const SizedBox(
                  width:10,
                ),





                Expanded(

                  child:

                  ElevatedButton.icon(

                    style:

                    ElevatedButton.styleFrom(

                      backgroundColor:
                      Colors.red,

                    ),



                    onPressed:(){


                      _deleteDialog(

                        context,

                        item.id,

                      );

                    },



                    icon:

                    const Icon(

                      Icons.delete,

                      color:
                      Colors.white,

                    ),



                    label:

                    const Text(

                      "Hapus",

                      style:

                      TextStyle(

                        color:
                        Colors.white,

                      ),

                    ),



                  ),



                ),



              ],



            ),



          ],


        ),


      ),



    );



  }







  void _deleteDialog(

      BuildContext context,

      String id,

      ){



    showDialog(

      context:context,


      builder:(context){



        return AlertDialog(

          title:

          const Text(
            "Hapus Broadcast?",
          ),



          content:

          const Text(

            "Broadcast yang dihapus tidak dapat dikembalikan.",

          ),



          actions:[



            TextButton(

              onPressed:(){

                Navigator.pop(context);

              },

              child:

              const Text(
                "Batal",
              ),

            ),




            ElevatedButton(

              style:

              ElevatedButton.styleFrom(

                backgroundColor:
                Colors.red,

              ),


              onPressed:()async{



                await context
                    .read<BroadcastProvider>()
                    .deleteBroadcast(

                  id,

                );



                if(!context.mounted)return;



                Navigator.pop(context);



              },



              child:

              const Text(

                "Hapus",

                style:

                TextStyle(

                  color:
                  Colors.white,

                ),

              ),



            ),



          ],



        );



      },



    );



  }




}