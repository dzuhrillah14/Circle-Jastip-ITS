import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/payment_provider.dart';

class PaymentManagement extends StatefulWidget{
  const PaymentManagement({super.key});

  @override
  State<PaymentManagement> createState()=>_PaymentManagementState();
}

class _PaymentManagementState extends State<PaymentManagement>{

  @override
  void initState(){
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_){
      if(!mounted)return;

      context.read<PaymentProvider>()
          .listenPayments("");
    });
  }


  @override
  Widget build(BuildContext context){

    return Scaffold(
      appBar:AppBar(
        title:
        const Text(
          "Payment Management",
        ),
      ),

      body:
      Consumer<PaymentProvider>(
        builder:(context,provider,child){

          if(provider.payments.isEmpty){

            return const Center(
              child:
              Text(
                "Belum ada pembayaran",
              ),
            );

          }


          return ListView.builder(

            padding:
            const EdgeInsets.all(16),

            itemCount:
            provider.payments.length,


            itemBuilder:(context,index){

              final payment=
              provider.payments[index];


              return Card(

                margin:
                const EdgeInsets.only(
                  bottom:16,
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
                        "Order ID : ${payment.orderId}",
                      ),

                      Text(
                        "Metode : ${payment.method}",
                      ),

                      Text(
                        "Status : ${payment.status}",
                      ),

                      const SizedBox(height:12),


                      Row(

                        children:[


                          Expanded(

                            child:
                            FilledButton(

                              onPressed:(){

                                provider.updateStatus(
                                  payment.id,
                                  "Diterima",
                                );

                              },

                              child:
                              const Text(
                                "Terima",
                              ),

                            ),

                          ),


                          const SizedBox(
                            width:10,
                          ),


                          Expanded(

                            child:
                            OutlinedButton(

                              onPressed:(){

                                provider.updateStatus(
                                  payment.id,
                                  "Ditolak",
                                );

                              },

                              child:
                              const Text(
                                "Tolak",
                              ),

                            ),

                          ),

                        ],

                      ),

                    ],

                  ),

                ),

              );

            },

          );

        },

      ),

    );

  }

}