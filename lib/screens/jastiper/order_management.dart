import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/order_model.dart';
import '../../providers/order_provider.dart';



class OrderManagement extends StatelessWidget {


  const OrderManagement({

    super.key,

  });







  @override
  Widget build(BuildContext context) {



    return Scaffold(



      appBar:

      AppBar(



        title:

        const Row(



          children:[



            Icon(

              Icons.inventory_2,

            ),



            SizedBox(

              width:8,

            ),



            Text(

              "Order Masuk",

            ),



          ],



        ),



      ),






      body:

      Consumer<OrderProvider>(



        builder:

            (context,provider,child){





          return StreamBuilder<List<OrderModel>>(



            stream:

            provider.getOrdersByJastiper(

              provider.currentUserId,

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







              final orders =

                  snapshot.data ?? [];







              if(orders.isEmpty){



                return const Center(

                  child:

                  Text(

                    "Belum ada order masuk",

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



                  return _orderCard(

                    context,

                    orders[index],

                    provider,

                  );



                },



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

      OrderProvider provider,



      ){



    final priceController =

    TextEditingController(

      text:

      order.price == 0

          ?

      ""

          :

      order.price.toString(),

    );






    return Container(



      margin:

      const EdgeInsets.only(

        bottom:18,

      ),





      padding:

      const EdgeInsets.all(18),






      decoration:

      BoxDecoration(



        color:

        Colors.white,



        borderRadius:

        BorderRadius.circular(22),





        boxShadow:[



          BoxShadow(



            color:

            Colors.black12,



            blurRadius:

            12,



            offset:

            const Offset(

              0,

              6,

            ),



          ),



        ],



      ),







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

                  Icons.person,

                ),



              ),






              const SizedBox(

                width:12,

              ),





              Expanded(



                child:

                Text(



                  order.customerName,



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

            height:18,

          ),








          _info(

            Icons.inventory_2,

            order.item,

          ),








          _info(

            Icons.numbers,

            "Jumlah : ${order.quantity}",

          ),








          _info(

            Icons.location_on,

            order.area,

          ),








          _info(

            Icons.access_time,

            order.deliveryTime,

          ),







          const SizedBox(

            height:15,

          ),







          const Text(



            "Input Harga Pesanan",



            style:

            TextStyle(



              fontWeight:

              FontWeight.bold,



              fontSize:16,



            ),



          ),








          const SizedBox(

            height:8,

          ),








          TextField(



            controller:

            priceController,



            keyboardType:

            TextInputType.number,



            decoration:

            InputDecoration(



              prefixText:

              "Rp ",



              prefixIcon:

              const Icon(

                Icons.money,

              ),



              border:

              OutlineInputBorder(



                borderRadius:

                BorderRadius.circular(14),



              ),



            ),



          ),







          const SizedBox(

            height:10,

          ),







          SizedBox(



            width:

            double.infinity,



            child:

            ElevatedButton.icon(



              onPressed:

                  () async {



                final price =

                int.tryParse(

                  priceController.text,

                );





                if(price == null ||

                    price <= 0){



                  ScaffoldMessenger.of(context)

                      .showSnackBar(



                    const SnackBar(



                      content:

                      Text(

                        "Masukkan harga yang valid",

                      ),



                    ),



                  );



                  return;



                }







                await provider.updateOrderPrice(



                  order.id,

                  price,



                );







                if(!context.mounted){

                  return;

                }








                ScaffoldMessenger.of(context)

                    .showSnackBar(



                  const SnackBar(



                    content:

                    Text(

                      "Harga berhasil disimpan",

                    ),



                  ),



                );





              },



              icon:

              const Icon(

                Icons.save,

              ),





              label:

              const Text(

                "Simpan Harga",

              ),



            ),



          ),







          const SizedBox(

            height:18,

          ),








          Container(



            padding:

            const EdgeInsets.all(12),





            decoration:

            BoxDecoration(



              color:

              order.paymentStatus == "Lunas"

                  ?

              Colors.green.shade50

                  :

              Colors.orange.shade50,



              borderRadius:

              BorderRadius.circular(14),



            ),





            child:

            Text(



              "Pembayaran : ${order.paymentStatus}",



              style:

              const TextStyle(



                fontWeight:

                FontWeight.bold,



              ),



            ),



          ),







          const SizedBox(

            height:18,

          ),







          const Text(



            "Status Pesanan",



            style:

            TextStyle(



              fontWeight:

              FontWeight.bold,



            ),



          ),







          const SizedBox(

            height:8,

          ),







          DropdownButtonFormField<String>(



            initialValue:



            [

              "Menunggu",

              "Diproses",

              "Pengantaran",

              "Diterima/Selesai",

            ].contains(order.status)



                ?

            order.status

                :

            "Menunggu",







            decoration:

            InputDecoration(



              prefixIcon:

              const Icon(

                Icons.local_shipping,

              ),



              border:

              OutlineInputBorder(



                borderRadius:

                BorderRadius.circular(14),



              ),



            ),







            items:



            const [



              "Menunggu",

              "Diproses",

              "Pengantaran",

              "Diterima/Selesai",



            ].map((status){



              return DropdownMenuItem(



                value:

                status,



                child:

                Text(

                  status,

                ),



              );



            }).toList(),







            onChanged:

                (value) async {



              if(value == null){

                return;

              }





              await provider.updateStatus(



                order,

                value,



              );



            },



          ),





        ],



      ),



    );



  }









  Widget _info(

      IconData icon,

      String text,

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





          Expanded(

            child:

            Text(

              text,

            ),

          ),



        ],



      ),



    );



  }



}