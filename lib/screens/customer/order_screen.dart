import 'package:flutter/material.dart';
import '../../models/broadcast_model.dart';
import 'create_order_screen.dart';


class OrderScreen extends StatelessWidget{


  final BroadcastModel broadcast;


  const OrderScreen({

    super.key,

    required this.broadcast,

  });



  @override
  Widget build(BuildContext context){


    return Scaffold(

      appBar:AppBar(

        title:
        const Text(
          "Detail Order",
        ),

      ),


      body:Padding(

        padding:
        const EdgeInsets.all(20),


        child:Column(

          crossAxisAlignment:
          CrossAxisAlignment.start,


          children:[


            Text(

              broadcast.title,

              style:
              const TextStyle(

                fontSize:24,

                fontWeight:
                FontWeight.bold,

              ),

            ),



            const SizedBox(height:15),



            Text(
              "📍 Area : ${broadcast.area}",
            ),


            Text(
              "🕒 Pengantaran : ${broadcast.deliveryTime}",
            ),



            const SizedBox(height:20),



            Text(
              broadcast.description,
            ),



            const Spacer(),



            SizedBox(

              width:
              double.infinity,


              child:
              ElevatedButton.icon(

                onPressed:(){


                  Navigator.push(

                    context,

                    MaterialPageRoute(

                      builder:(_)=>

                          CreateOrderScreen(

                            broadcast:
                            broadcast,

                          ),

                    ),

                  );


                },


                icon:
                const Icon(
                  Icons.shopping_cart,
                ),


                label:
                const Text(
                  "Pesan Sekarang",
                ),

              ),

            ),



          ],

        ),

      ),

    );

  }


}