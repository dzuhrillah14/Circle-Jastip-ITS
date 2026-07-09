import 'package:flutter/material.dart';
import 'package:provider/provider.dart';


import '../../models/order_model.dart';
import '../../providers/order_provider.dart';





class PaymentScreen extends StatefulWidget {



  final OrderModel order;



  const PaymentScreen({

    super.key,

    required this.order,

  });







  @override
  State<PaymentScreen> createState() =>
      _PaymentScreenState();



}








class _PaymentScreenState
    extends State<PaymentScreen>{



  bool loading = false;








  Future<void> processPayment() async {



    setState((){


      loading = true;


    });






    try{



      await context

          .read<OrderProvider>()

          .updatePaymentStatus(



        widget.order.id,

        "Lunas",



      );








      if(!mounted){

        return;

      }







      ScaffoldMessenger.of(context)

          .showSnackBar(



        const SnackBar(



          content:

          Text(

            "Pembayaran berhasil",

          ),



        ),



      );







      Navigator.pop(context);






    }catch(e){



      if(!mounted){

        return;

      }







      ScaffoldMessenger.of(context)

          .showSnackBar(



        SnackBar(



          content:

          Text(

            "Pembayaran gagal: $e",

          ),



        ),



      );






    }finally{



      if(mounted){



        setState((){


          loading = false;



        });



      }



    }



  }









  @override
  Widget build(BuildContext context){



    final order = widget.order;






    return Scaffold(



      appBar:

      AppBar(



        title:

        const Row(



          children:[



            Icon(

              Icons.payment,

            ),



            SizedBox(

              width:8,

            ),



            Text(

              "Pembayaran",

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






            Container(



              padding:

              const EdgeInsets.all(20),





              decoration:

              BoxDecoration(



                color:

                Colors.white,



                borderRadius:

                BorderRadius.circular(20),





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





                  const Text(



                    "Detail Pesanan",



                    style:

                    TextStyle(



                      fontSize:20,



                      fontWeight:

                      FontWeight.bold,



                    ),



                  ),






                  const SizedBox(

                    height:20,

                  ),








                  _item(

                    Icons.shopping_bag,

                    "Barang",

                    order.item,

                  ),






                  _item(

                    Icons.numbers,

                    "Jumlah",

                    "${order.quantity}",

                  ),






                  _item(

                    Icons.location_on,

                    "Area",

                    order.area,

                  ),






                  _item(

                    Icons.access_time,

                    "Pengantaran",

                    order.deliveryTime,

                  ),






                  const Divider(),







                  _item(

                    Icons.money,

                    "Total",

                    "Rp ${order.total}",

                  ),






                ],



              ),



            ),







            const SizedBox(

              height:25,

            ),







            Container(



              width:

              double.infinity,



              padding:

              const EdgeInsets.all(18),






              decoration:

              BoxDecoration(



                color:

                Colors.green.shade50,



                borderRadius:

                BorderRadius.circular(18),



              ),






              child:

              Column(



                children:[





                  const Icon(



                    Icons.account_balance_wallet,



                    size:50,



                    color:

                    Colors.green,



                  ),






                  const SizedBox(

                    height:10,

                  ),





                  const Text(



                    "Pembayaran Jastip",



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



                    "Total pembayaran Rp ${order.total}",



                    style:

                    const TextStyle(

                      fontSize:16,

                    ),



                  ),




                ],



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



                onPressed:

                loading

                    ?

                null

                    :

                processPayment,





                icon:

                loading

                    ?

                const SizedBox(



                  width:22,

                  height:22,



                  child:

                  CircularProgressIndicator(



                    strokeWidth:3,



                  ),



                )

                    :

                const Icon(

                  Icons.check_circle,

                ),






                label:

                Text(



                  loading

                      ?

                  "Memproses..."

                      :

                  "Bayar Sekarang",



                  style:

                  const TextStyle(

                    fontSize:17,

                    fontWeight:

                    FontWeight.bold,

                  ),



                ),




              ),



            ),





          ],



        ),



      ),



    );



  }









  Widget _item(

      IconData icon,

      String title,

      String value,

      ){



    return Padding(



      padding:

      const EdgeInsets.only(

        bottom:12,

      ),





      child:

      Row(



        children:[



          Icon(

            icon,

            size:22,

          ),




          const SizedBox(

            width:10,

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