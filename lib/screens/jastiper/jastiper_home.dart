import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/auth_provider.dart';

import 'add_broadcast.dart';
import 'broadcast_list_screen.dart';
import 'chat_list_screen.dart';
import 'notification_screen.dart';
import 'order_management.dart';
import 'customer_management.dart';



class JastiperHome extends StatelessWidget{


  const JastiperHome({
    super.key,
  });



  @override
  Widget build(BuildContext context){


    final auth =
    context.read<AuthProvider>();


    return Scaffold(


      appBar:AppBar(

        title:

        const Row(

          children:[

            Icon(
              Icons.storefront,
            ),

            SizedBox(
              width:8,
            ),

            Text(
              "Dashboard Jastiper",
            ),

          ],

        ),



        actions:[


          IconButton(

            icon:

            const Icon(
              Icons.logout,
            ),



            onPressed:()async{


              await auth.logout();



              if(!context.mounted)return;



              Navigator.pushReplacementNamed(

                context,

                "/login",

              );



            },


          ),


        ],


      ),



      body:

      SingleChildScrollView(

        padding:
        const EdgeInsets.all(16),


        child:

        Column(

          crossAxisAlignment:
          CrossAxisAlignment.start,


          children:[



            const Text(

              "Selamat Datang 👋",

              style:

              TextStyle(

                fontSize:26,

                fontWeight:
                FontWeight.bold,

              ),

            ),



            const SizedBox(height:8),



            const Text(

              "Kelola bisnis jastip kamu dengan mudah",

              style:

              TextStyle(

                color:
                Colors.grey,

              ),

            ),



            const SizedBox(height:25),




            GridView.count(

              crossAxisCount:2,

              shrinkWrap:true,

              physics:
              const NeverScrollableScrollPhysics(),


              crossAxisSpacing:15,

              mainAxisSpacing:15,



              children:[



                _menuCard(

                  context,

                  Icons.add_shopping_cart,

                  "Tambah\nJastip",

                  Colors.blue,


                      (){

                    Navigator.push(

                      context,

                      MaterialPageRoute(

                        builder:(_)=>

                        const AddBroadcast(),

                      ),

                    );

                  },


                ),



                _menuCard(

                  context,

                  Icons.campaign,

                  "Broadcast\nSaya",

                  Colors.orange,


                      (){

                    Navigator.push(

                      context,

                      MaterialPageRoute(

                        builder:(_)=>

                        const BroadcastListScreen(),

                      ),

                    );

                  },


                ),




                _menuCard(

                  context,

                  Icons.chat,

                  "Chat\nCustomer",

                  Colors.green,


                      (){

                    Navigator.push(

                      context,

                      MaterialPageRoute(

                        builder:(_)=>

                        const ChatListScreen(),

                      ),

                    );

                  },


                ),




                _menuCard(

                  context,

                  Icons.notifications,

                  "Notifikasi",

                  Colors.red,


                      (){

                    Navigator.push(

                      context,

                      MaterialPageRoute(

                        builder:(_)=>

                        const NotificationScreen(),

                      ),

                    );

                  },


                ),




                _menuCard(

                  context,

                  Icons.inventory_2,

                  "Order\nMasuk",

                  Colors.purple,


                      (){

                    Navigator.push(

                      context,

                      MaterialPageRoute(

                        builder:(_)=>

                        const OrderManagement(),

                      ),

                    );

                  },


                ),




                _menuCard(

                  context,

                  Icons.people,

                  "Customer\nOnline",

                  Colors.teal,


                      (){

                    Navigator.push(

                      context,

                      MaterialPageRoute(

                        builder:(_)=>

                        const CustomerManagement(),

                      ),

                    );

                  },


                ),



              ],


            ),



          ],


        ),


      ),


    );


  }






  Widget _menuCard(

      BuildContext context,

      IconData icon,

      String title,

      Color color,

      VoidCallback onTap,

      ){


    return InkWell(

      onTap:onTap,


      borderRadius:

      BorderRadius.circular(20),



      child:

      Container(

        decoration:

        BoxDecoration(

          color:

          color.withValues(
            alpha:0.15,
          ),


          borderRadius:

          BorderRadius.circular(20),


        ),



        child:

        Column(

          mainAxisAlignment:

          MainAxisAlignment.center,


          children:[



            CircleAvatar(

              radius:30,


              backgroundColor:

              color,


              child:

              Icon(

                icon,

                color:
                Colors.white,

                size:32,

              ),


            ),




            const SizedBox(
              height:12,
            ),




            Text(

              title,

              textAlign:

              TextAlign.center,


              style:

              const TextStyle(

                fontWeight:
                FontWeight.bold,

                fontSize:16,

              ),

            ),



          ],



        ),



      ),



    );



  }



}