import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:provider/provider.dart';

import '../../models/order_model.dart';
import '../../providers/order_provider.dart';

import 'payment_screen.dart';



class MyOrderScreen extends StatelessWidget {


  const MyOrderScreen({
    super.key,
  });





  @override
  Widget build(BuildContext context) {


    final user =
        FirebaseAuth.instance.currentUser;



    return Scaffold(



      appBar:

      AppBar(

        title:

        const Row(

          children:[


            Icon(

              Icons.receipt_long,

            ),


            SizedBox(

              width:8,

            ),



            Text(

              "Pesanan Saya",

            ),



          ],

        ),

      ),






      body:



      user == null

          ?



      const Center(

        child:

        Text(

          "User tidak ditemukan",

        ),

      )



          :



      StreamBuilder<List<OrderModel>>(



        stream:

        context

            .read<OrderProvider>()

            .listenCustomerOrders(

          user.uid,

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

                "Terjadi error: ${snapshot.error}",

              ),

            );


          }






          final orders =

              snapshot.data ?? [];






          if(orders.isEmpty){



            return Center(


              child:

              Column(


                mainAxisAlignment:

                MainAxisAlignment.center,



                children:[




                  Icon(

                    Icons.shopping_bag_outlined,

                    size:

                    90,

                    color:

                    Colors.grey.shade400,

                  ),





                  const SizedBox(

                    height:15,

                  ),





                  const Text(

                    "Belum ada pesanan",

                    style:

                    TextStyle(

                      fontSize:18,

                    ),

                  ),




                  const SizedBox(

                    height:8,

                  ),




                  const Text(

                    "Pesanan yang dibuat akan muncul disini",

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

            orders.length,



            itemBuilder:

                (context,index){



              final order =

              orders[index];




              return _orderCard(

                context,

                order,

              );



            },



          );



        },



      ),




    );



  }








  Widget _orderCard(

      BuildContext context,

      OrderModel order,

      ){



    return Card(



      margin:

      const EdgeInsets.only(

        bottom:16,

      ),




      elevation:

      4,



      shape:

      RoundedRectangleBorder(


        borderRadius:

        BorderRadius.circular(18),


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




            Row(



              children:[



                const CircleAvatar(


                  child:

                  Icon(

                    Icons.shopping_cart,

                  ),


                ),





                const SizedBox(

                  width:12,

                ),





                Expanded(



                  child:

                  Text(



                    order.title,



                    style:

                    const TextStyle(



                      fontSize:18,

                      fontWeight:

                      FontWeight.bold,



                    ),



                  ),



                ),



              ],



            ),





            const SizedBox(

              height:15,

            ),






            _info(

              Icons.shopping_bag,

              "Barang",

              order.item,

            ),





            _info(

              Icons.numbers,

              "Jumlah",

              "${order.quantity}",

            ),





            _info(

              Icons.location_on,

              "Area",

              order.area,

            ),





            _info(

              Icons.access_time,

              "Pengantaran",

              order.deliveryTime,

            ),





            _info(

              Icons.payments,

              "Total",

              "Rp ${order.total}",

            ),






            const SizedBox(

              height:12,

            ),






            Row(



              children:[



                Expanded(



                  child:

                  Chip(



                    avatar:

                    const Icon(

                      Icons.info,

                      size:18,

                    ),



                    label:

                    Text(

                      order.status,

                    ),



                  ),



                ),





                const SizedBox(

                  width:8,

                ),





                Expanded(



                  child:

                  Chip(



                    avatar:

                    const Icon(

                      Icons.payment,

                      size:18,

                    ),



                    label:

                    Text(

                      order.paymentStatus,

                    ),



                  ),



                ),




              ],



            ),






            const SizedBox(

              height:10,

            ),






            if(order.paymentStatus != "Lunas")

              SizedBox(



                width:

                double.infinity,




                child:

                ElevatedButton.icon(



                  onPressed:(){



                    Navigator.push(

                      context,

                      MaterialPageRoute(



                        builder:

                            (_)=>

                            PaymentScreen(

                              order:

                              order,

                            ),



                      ),



                    );



                  },





                  icon:

                  const Icon(

                    Icons.payment,

                  ),





                  label:

                  const Text(

                    "Bayar Sekarang",

                  ),



                ),



              ),





          ],



        ),



      ),



    );



  }








  Widget _info(

      IconData icon,

      String title,

      String value,

      ){



    return Padding(



      padding:

      const EdgeInsets.only(

        bottom:8,

      ),




      child:

      Row(



        children:[



          Icon(

            icon,

            size:20,

          ),




          const SizedBox(

            width:8,

          ),




          Text(

            "$title : ",

            style:

            const TextStyle(

              fontWeight:

              FontWeight.bold,

            ),

          ),




          Expanded(



            child:

            Text(

              value,

            ),



          ),



        ],



      ),



    );



  }



}