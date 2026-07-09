import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/broadcast_model.dart';

import '../../providers/auth_provider.dart';
import '../../providers/broadcast_provider.dart';


import 'detail_broadcast.dart';
import 'my_order_screen.dart';
import 'customer_chat_list_screen.dart';




class CustomerHome extends StatefulWidget {


  const CustomerHome({

    super.key,

  });



  @override
  State<CustomerHome> createState() =>
      _CustomerHomeState();


}






class _CustomerHomeState extends State<CustomerHome> {



  int currentIndex = 0;



  late final List<Widget> pages;




  @override
  void initState(){


    super.initState();



    pages = [

      const BroadcastPage(),

      const CustomerChatListScreen(),

      const MyOrderScreen(),


    ];


  }







  Future<void> logout() async {



    await context

        .read<AuthProvider>()

        .logout();




    if(!mounted)return;




    Navigator.pushNamedAndRemoveUntil(

      context,

      "/login",

          (route)=>false,

    );



  }







  @override
  Widget build(BuildContext context){



    return Scaffold(




      appBar:

      AppBar(



        title:

        const Row(

          children:[



            Icon(

              Icons.shopping_bag,

            ),



            SizedBox(

              width:8,

            ),




            Text(

              "Circle Jastip ITS",

            ),



          ],

        ),






        actions:[



          IconButton(



            onPressed:

            logout,



            icon:

            const Icon(

              Icons.logout,

            ),



          ),



        ],



      ),







      body:

      pages[currentIndex],






      bottomNavigationBar:

      NavigationBar(



        selectedIndex:

        currentIndex,




        onDestinationSelected:

            (index){


          setState((){


            currentIndex = index;



          });



        },




        destinations:[



          const NavigationDestination(

            icon:

            Icon(

              Icons.home_outlined,

            ),

            selectedIcon:

            Icon(

              Icons.home,

            ),

            label:

            "Home",

          ),






          const NavigationDestination(

            icon:

            Icon(

              Icons.chat_outlined,

            ),

            selectedIcon:

            Icon(

              Icons.chat,

            ),

            label:

            "Chat",

          ),





          const NavigationDestination(

            icon:

            Icon(

              Icons.receipt_long_outlined,

            ),

            selectedIcon:

            Icon(

              Icons.receipt_long,

            ),

            label:

            "Order",

          ),




        ],



      ),




    );



  }




}









class BroadcastPage extends StatelessWidget {


  const BroadcastPage({

    super.key,

  });





  @override
  Widget build(BuildContext context){



    return StreamBuilder<List<BroadcastModel>>(



      stream:

      context

          .read<BroadcastProvider>()

          .broadcasts(),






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

              "Error : ${snapshot.error}",

            ),

          );



        }







        final broadcasts =

            snapshot.data ?? [];






        if(broadcasts.isEmpty){



          return const Center(

            child:

            Column(



              mainAxisAlignment:

              MainAxisAlignment.center,



              children:[



                Icon(

                  Icons.campaign_outlined,

                  size:90,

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

          broadcasts.length,





          itemBuilder:

              (context,index){



            final broadcast =

            broadcasts[index];





            return Card(



              elevation:

              4,



              margin:

              const EdgeInsets.only(

                bottom:16,

              ),




              shape:

              RoundedRectangleBorder(



                borderRadius:

                BorderRadius.circular(18),



              ),






              child:

              InkWell(



                borderRadius:

                BorderRadius.circular(18),



                onTap:(){



                  Navigator.push(

                    context,

                    MaterialPageRoute(

                      builder:

                          (_)=>

                          DetailBroadcast(

                            broadcast:

                            broadcast,

                          ),

                    ),

                  );



                },






                child:

                Padding(



                  padding:

                  const EdgeInsets.all(16),




                  child:

                  Column(



                    crossAxisAlignment:

                    CrossAxisAlignment.start,



                    children:[




                      if(broadcast.imageUrl.isNotEmpty)

                        ClipRRect(



                          borderRadius:

                          BorderRadius.circular(15),




                          child:

                          Image.network(



                            broadcast.imageUrl,



                            height:

                            170,



                            width:

                            double.infinity,



                            fit:

                            BoxFit.cover,



                          ),



                        ),






                      const SizedBox(

                        height:12,

                      ),





                      Text(



                        broadcast.title,



                        style:

                        const TextStyle(



                          fontSize:20,



                          fontWeight:

                          FontWeight.bold,



                        ),



                      ),





                      const SizedBox(

                        height:8,

                      ),





                      Text(

                        "📍 ${broadcast.area}",

                      ),




                      Text(

                        "🕒 ${broadcast.deliveryTime}",

                      ),





                      const SizedBox(

                        height:8,

                      ),





                      Text(

                        broadcast.description,



                        maxLines:

                        3,



                        overflow:

                        TextOverflow.ellipsis,



                      ),




                    ],



                  ),



                ),



              ),



            );



          },



        );



      },



    );



  }



}