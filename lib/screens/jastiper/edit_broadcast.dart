import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/broadcast_model.dart';
import '../../providers/broadcast_provider.dart';



class EditBroadcast extends StatefulWidget{


  final BroadcastModel broadcast;



  const EditBroadcast({

    super.key,

    required this.broadcast,

  });



  @override
  State<EditBroadcast>createState()=>_EditBroadcastState();


}




class _EditBroadcastState extends State<EditBroadcast>{



  late TextEditingController titleController;

  late TextEditingController areaController;

  late TextEditingController deliveryController;

  late TextEditingController descriptionController;



  bool loading=false;





  @override
  void initState(){


    super.initState();



    titleController=
        TextEditingController(

          text:
          widget.broadcast.title,

        );



    areaController=
        TextEditingController(

          text:
          widget.broadcast.area,

        );



    deliveryController=
        TextEditingController(

          text:
          widget.broadcast.deliveryTime,

        );



    descriptionController=
        TextEditingController(

          text:
          widget.broadcast.description,

        );



  }







  Future<void>updateBroadcast()async{



    if(titleController.text.trim().isEmpty ||
        areaController.text.trim().isEmpty ||
        deliveryController.text.trim().isEmpty){


      ScaffoldMessenger.of(context)
          .showSnackBar(

        const SnackBar(

          content:

          Text(
            "Data wajib diisi",
          ),

        ),

      );


      return;


    }




    setState((){

      loading=true;

    });



    try{


      final updated =
      widget.broadcast.copyWith(


        title:

        titleController.text.trim(),



        area:

        areaController.text.trim(),



        deliveryTime:

        deliveryController.text.trim(),



        description:

        descriptionController.text.trim(),



      );




      await context
          .read<BroadcastProvider>()
          .updateBroadcast(

        widget.broadcast.id,

        updated,

      );





      if(!mounted)return;



      ScaffoldMessenger.of(context)
          .showSnackBar(

        const SnackBar(

          content:

          Text(
            "Broadcast berhasil diperbarui",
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
            "Gagal update: $e",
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
              Icons.edit,
            ),


            SizedBox(
              width:8,
            ),


            Text(
              "Edit Broadcast",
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

          children:[



            _input(

              titleController,

              Icons.title,

              "Judul Jastip",

            ),



            const SizedBox(
              height:15,
            ),




            _input(

              areaController,

              Icons.location_on,

              "Area",

            ),




            const SizedBox(
              height:15,
            ),





            _input(

              deliveryController,

              Icons.access_time,

              "Pengantaran (pukul)",

            ),





            const SizedBox(
              height:15,
            ),





            _input(

              descriptionController,

              Icons.description,

              "Deskripsi",

              maxLines:4,

            ),




            const SizedBox(
              height:30,
            ),





            SizedBox(

              width:

              double.infinity,


              height:

              52,


              child:

              ElevatedButton.icon(

                onPressed:

                loading

                    ?

                null

                    :

                updateBroadcast,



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

                  Icons.save,

                ),



                label:

                Text(

                  loading

                      ?

                  "Menyimpan..."

                      :

                  "Simpan",

                ),



              ),


            ),



          ],



        ),



      ),



    );



  }





  Widget _input(

      TextEditingController controller,

      IconData icon,

      String label,

      {

        int maxLines=1,

      }){


    return TextField(

      controller:

      controller,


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


    titleController.dispose();

    areaController.dispose();

    deliveryController.dispose();

    descriptionController.dispose();



    super.dispose();


  }



}