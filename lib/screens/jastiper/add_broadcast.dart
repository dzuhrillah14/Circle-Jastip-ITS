import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:provider/provider.dart';

import '../../models/broadcast_model.dart';
import '../../providers/broadcast_provider.dart';
import '../../services/location_service.dart';
import '../../services/storage_service.dart';



class AddBroadcast extends StatefulWidget {


  const AddBroadcast({

    super.key,

  });




  @override
  State<AddBroadcast> createState() =>

      _AddBroadcastState();



}








class _AddBroadcastState

    extends State<AddBroadcast> {



  final titleController =

  TextEditingController();



  final areaController =

  TextEditingController();



  final deliveryController =

  TextEditingController();



  final descriptionController =

  TextEditingController();





  final ImagePicker picker =

  ImagePicker();



  final StorageService storage =

  StorageService();





  File? imageFile;



  double latitude = 0;


  double longitude = 0;



  bool loading = false;









  Future<void> pickImage() async {



    final result =

    await picker.pickImage(



      source:

      ImageSource.gallery,



    );







    if(result != null && mounted){



      setState((){



        imageFile =

            File(result.path);



      });



    }



  }









  Future<void> getLocation() async {



    try{



      final position =

      await LocationService.getCurrentLocation();







      if(!mounted){

        return;

      }







      setState((){



        latitude =

            position.latitude;



        longitude =

            position.longitude;



      });







      if(!mounted){

        return;

      }







      ScaffoldMessenger.of(context)

          .showSnackBar(



        const SnackBar(



          content:

          Text(

            "Lokasi berhasil diambil",

          ),



        ),



      );







    }

    catch(e){





      if(!mounted){

        return;

      }







      ScaffoldMessenger.of(context)

          .showSnackBar(



        SnackBar(



          content:

          Text(

            "Lokasi gagal: $e",

          ),



        ),



      );





    }



  }









  Future<void> saveBroadcast() async {



    final user =

        FirebaseAuth.instance.currentUser;







    if(user == null){

      return;

    }








    if(titleController.text.trim().isEmpty ||

        areaController.text.trim().isEmpty ||

        deliveryController.text.trim().isEmpty){



      ScaffoldMessenger.of(context)

          .showSnackBar(



        const SnackBar(



          content:

          Text(

            "Judul, area dan pengantaran wajib diisi",

          ),



        ),



      );



      return;



    }








    setState((){



      loading = true;



    });







    try{



      String imageUrl = "";







      if(imageFile != null){



        final uploaded =

        await storage.uploadBroadcastImage(



          imageFile!,



          user.uid,



        );






        imageUrl =

            uploaded ?? "";



      }







      final broadcast =

      BroadcastModel(



        id: "",



        jastiperId:

        user.uid,



        title:

        titleController.text.trim(),



        area:

        areaController.text.trim(),



        deliveryTime:

        deliveryController.text.trim(),



        description:

        descriptionController.text.trim(),



        imageUrl:

        imageUrl,



        latitude:

        latitude,



        longitude:

        longitude,



        customerCount:

        0,



        isActive:

        true,



        createdAt:

        DateTime.now(),



      );







      await context

          .read<BroadcastProvider>()

          .addBroadcast(

        broadcast,

      );








      if(!mounted){

        return;

      }








      ScaffoldMessenger.of(context)

          .showSnackBar(



        const SnackBar(



          content:

          Text(

            "Broadcast berhasil dibuat",

          ),



        ),



      );







      Navigator.pop(context);








    }

    catch(e){



      if(!mounted){

        return;

      }







      ScaffoldMessenger.of(context)

          .showSnackBar(



        SnackBar(



          content:

          Text(

            "Gagal membuat broadcast: $e",

          ),



        ),



      );







    }

    finally{



      if(mounted){



        setState((){



          loading = false;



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

              Icons.add_business,

            ),



            SizedBox(

              width:8,

            ),



            Text(

              "Tambah Jastip",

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

              "Pengantaran",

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

              height:20,

            ),






            if(imageFile != null)

              ClipRRect(



                borderRadius:

                BorderRadius.circular(15),



                child:

                Image.file(



                  imageFile!,



                  height:

                  180,



                  width:

                  double.infinity,



                  fit:

                  BoxFit.cover,



                ),



              ),








            const SizedBox(

              height:15,

            ),







            Row(



              children:[



                Expanded(



                  child:

                  ElevatedButton.icon(



                    onPressed:

                    pickImage,



                    icon:

                    const Icon(

                      Icons.image,

                    ),



                    label:

                    const Text(

                      "Upload",

                    ),



                  ),



                ),






                const SizedBox(

                  width:10,

                ),






                Expanded(



                  child:

                  ElevatedButton.icon(



                    onPressed:

                    getLocation,



                    icon:

                    const Icon(

                      Icons.location_on,

                    ),



                    label:

                    const Text(

                      "Lokasi",

                    ),



                  ),



                ),




              ],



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

                saveBroadcast,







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

                  "Simpan Broadcast",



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

        int maxLines = 1,

      }

      ){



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