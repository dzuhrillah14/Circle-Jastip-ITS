import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:provider/provider.dart';

import '../../models/broadcast_model.dart';
import '../../models/order_model.dart';

import '../../providers/order_provider.dart';
import '../../services/firestore_service.dart';



class CreateOrderScreen extends StatefulWidget {


  final BroadcastModel broadcast;



  const CreateOrderScreen({

    super.key,

    required this.broadcast,

  });




  @override
  State<CreateOrderScreen> createState() =>
      _CreateOrderScreenState();



}






class _CreateOrderScreenState
    extends State<CreateOrderScreen> {



  final itemController =
  TextEditingController();



  final quantityController =
  TextEditingController(
    text: "1",
  );



  final noteController =
  TextEditingController();



  final FirestoreService firestoreService =
  FirestoreService();




  bool loading = false;






  Future<void> submitOrder() async {



    final user =
        FirebaseAuth.instance.currentUser;



    if(user == null){

      return;

    }






    if(itemController.text.trim().isEmpty){



      ScaffoldMessenger.of(context)
          .showSnackBar(

        const SnackBar(

          content:

          Text(
            "Nama barang wajib diisi",
          ),

        ),

      );


      return;

    }





    setState((){

      loading = true;

    });





    try {



      final quantity =

          int.tryParse(

              quantityController.text.trim()

          ) ?? 1;







      final order = OrderModel(



        id:"",



        customerId:

        user.uid,



        customerName:

        user.email ??
            "Customer",




        jastiperId:

        widget.broadcast.jastiperId,




        broadcastId:

        widget.broadcast.id,





        title:

        widget.broadcast.title,




        item:

        itemController.text.trim(),





        quantity:

        quantity,





        price:

        0,





        total:

        0,





        area:

        widget.broadcast.area,





        deliveryTime:

        widget.broadcast.deliveryTime,





        note:

        noteController.text.trim(),





        paymentStatus:

        "Belum Bayar",





        status:

        "Menunggu",





        createdAt:

        DateTime.now(),



      );







      await context

          .read<OrderProvider>()

          .createOrder(

        order,

      );








      await firestoreService

          .createChatRoom(



        customerId:

        user.uid,




        customerName:

        user.email ??
            "Customer",




        jastiperId:

        widget.broadcast.jastiperId,




        jastiperName:

        "Jastiper",




        broadcastId:

        widget.broadcast.id,



      );







      if(!mounted)return;





      ScaffoldMessenger.of(context)

          .showSnackBar(


        const SnackBar(

          content:

          Text(

            "Order berhasil dibuat",

          ),

        ),


      );






      Navigator.pop(context);






    }catch(e){



      if(!mounted)return;




      ScaffoldMessenger.of(context)

          .showSnackBar(


        SnackBar(

          content:

          Text(

            "Gagal membuat order: $e",

          ),

        ),


      );



    }finally{



      if(mounted){


        setState((){

          loading=false;


        });


      }



    }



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

              Icons.shopping_cart_checkout,

            ),


            SizedBox(

              width:8,

            ),


            Text(

              "Buat Order",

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





            Card(


              elevation:

              3,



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



                    Text(

                      widget.broadcast.title,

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

                      "📍 ${widget.broadcast.area}",

                    ),




                    Text(

                      "🕒 ${widget.broadcast.deliveryTime}",

                    ),



                  ],


                ),


              ),



            ),






            const SizedBox(

              height:20,

            ),







            _field(

              itemController,

              "Nama Barang",

              Icons.shopping_bag,

            ),





            const SizedBox(

              height:15,

            ),






            _field(

              quantityController,

              "Jumlah",

              Icons.numbers,

              type:

              TextInputType.number,

            ),





            const SizedBox(

              height:15,

            ),






            _field(

              noteController,

              "Catatan",

              Icons.note,

              maxLines:3,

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

                submitOrder,



                icon:

                loading

                    ?

                const SizedBox(

                  width:20,

                  height:20,

                  child:

                  CircularProgressIndicator(),

                )

                    :

                const Icon(

                  Icons.send,

                ),





                label:

                Text(

                  loading

                      ?

                  "Mengirim..."

                      :

                  "Buat Pesanan",

                ),



              ),



            ),




          ],



        ),



      ),



    );



  }







  Widget _field(

      TextEditingController controller,

      String label,

      IconData icon,

      {

        TextInputType? type,

        int maxLines=1,

      }

      ){



    return TextField(



      controller:

      controller,



      keyboardType:

      type,



      maxLines:

      maxLines,



      decoration:

      InputDecoration(



        labelText:

        label,



        prefixIcon:

        Icon(

          icon,

        ),



        border:

        OutlineInputBorder(



          borderRadius:

          BorderRadius.circular(14),



        ),



      ),



    );



  }







  @override
  void dispose(){


    itemController.dispose();

    quantityController.dispose();

    noteController.dispose();



    super.dispose();


  }



}