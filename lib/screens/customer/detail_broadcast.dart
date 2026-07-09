import 'package:flutter/material.dart';

import '../../models/broadcast_model.dart';
import 'create_order_screen.dart';



class DetailBroadcast extends StatelessWidget{


  final BroadcastModel broadcast;



  const DetailBroadcast({

    super.key,

    required this.broadcast,

  });





  @override
  Widget build(BuildContext context){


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
              "Detail Jastip",
            ),


          ],

        ),

      ),





      body:

      SingleChildScrollView(

        padding:

        const EdgeInsets.all(20),



        child:

        Column(

          crossAxisAlignment:

          CrossAxisAlignment.start,


          children:[




            if(broadcast.imageUrl.isNotEmpty)

              ClipRRect(

                borderRadius:

                BorderRadius.circular(18),



                child:

                Image.network(

                  broadcast.imageUrl,

                  height:220,

                  width:
                  double.infinity,

                  fit:
                  BoxFit.cover,

                ),


              ),





            const SizedBox(
              height:20,
            ),






            Text(

              broadcast.title,

              style:

              const TextStyle(

                fontSize:26,

                fontWeight:
                FontWeight.bold,

              ),

            ),





            const SizedBox(
              height:15,
            ),





            _cardInfo(

              Icons.location_on,

              "Area",

              broadcast.area,

            ),





            _cardInfo(

              Icons.access_time,

              "Waktu Pengantaran",

              broadcast.deliveryTime,

            ),





            _cardInfo(

              Icons.people,

              "Customer",

              "${broadcast.customerCount} orang",

            ),






            const SizedBox(
              height:20,
            ),






            const Text(

              "Deskripsi",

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






            Text(

              broadcast.description,

              style:

              const TextStyle(

                fontSize:16,

              ),

            ),






            const SizedBox(
              height:30,
            ),






            SizedBox(

              width:

              double.infinity,


              height:

              55,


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

                  Icons.shopping_cart_checkout,

                ),



                label:

                const Text(

                  "Pesan Sekarang",

                  style:

                  TextStyle(

                    fontSize:16,

                  ),

                ),



              ),



            ),





          ],



        ),



      ),



    );



  }








  Widget _cardInfo(

      IconData icon,

      String title,

      String value,

      ){



    return Card(

      margin:

      const EdgeInsets.only(
        bottom:12,
      ),



      child:

      ListTile(


        leading:

        CircleAvatar(

          child:

          Icon(
            icon,
          ),

        ),



        title:

        Text(

          title,

          style:

          const TextStyle(

            fontWeight:
            FontWeight.bold,

          ),

        ),



        subtitle:

        Text(
          value,
        ),



      ),



    );



  }





}