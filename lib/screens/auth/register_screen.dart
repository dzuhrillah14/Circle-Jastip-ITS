import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/auth_provider.dart';


class RegisterScreen extends StatefulWidget{

  const RegisterScreen({super.key});


  @override
  State<RegisterScreen>createState()=>_RegisterScreenState();

}



class _RegisterScreenState extends State<RegisterScreen>{


  final nameController=
  TextEditingController();


  final emailController=
  TextEditingController();


  final passwordController=
  TextEditingController();



  bool hidePassword=true;


  String role="customer";




  Future<void>register()async{


    if(nameController.text.trim().isEmpty ||
        emailController.text.trim().isEmpty ||
        passwordController.text.trim().isEmpty){


      ScaffoldMessenger.of(context)
          .showSnackBar(

        const SnackBar(

          content:

          Text(
            "Semua data wajib diisi",
          ),

        ),

      );


      return;

    }




    if(passwordController.text.trim().length < 6){


      ScaffoldMessenger.of(context)
          .showSnackBar(

        const SnackBar(

          content:

          Text(
            "Password minimal 6 karakter",
          ),

        ),

      );


      return;

    }




    final auth =
    context.read<AuthProvider>();



    try{


      await auth.register(

        name:
        nameController.text.trim(),


        email:
        emailController.text.trim(),


        password:
        passwordController.text.trim(),


        role:
        role,


      );



      if(!mounted)return;



      ScaffoldMessenger.of(context)
          .showSnackBar(

        const SnackBar(

          content:

          Text(
            "Registrasi berhasil",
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
            "Registrasi gagal: $e",
          ),

        ),

      );



    }



  }





  @override
  Widget build(BuildContext context){


    return Scaffold(

      backgroundColor:
      const Color(0xfff5f7fb),



      body:

      SafeArea(

        child:

        SingleChildScrollView(

          padding:
          const EdgeInsets.all(24),


          child:

          Column(

            crossAxisAlignment:
            CrossAxisAlignment.start,


            children:[



              const Text(

                "Register",

                style:

                TextStyle(

                  fontSize:32,

                  fontWeight:
                  FontWeight.bold,

                ),

              ),



              const SizedBox(
                height:30,
              ),




              Container(

                padding:
                const EdgeInsets.all(24),


                decoration:

                BoxDecoration(

                  color:
                  Colors.white,


                  borderRadius:
                  BorderRadius.circular(24),


                  boxShadow:[

                    BoxShadow(

                      color:
                      Colors.black12,

                      blurRadius:20,

                      offset:
                      Offset(0,10),

                    ),

                  ],

                ),



                child:

                Column(

                  children:[



                    TextField(

                      controller:
                      nameController,


                      decoration:

                      InputDecoration(

                        labelText:
                        "Nama",

                        prefixIcon:

                        const Icon(
                          Icons.person_outline,
                        ),


                        border:

                        OutlineInputBorder(

                          borderRadius:
                          BorderRadius.circular(14),

                        ),

                      ),

                    ),



                    const SizedBox(
                      height:15,
                    ),




                    TextField(

                      controller:
                      emailController,


                      keyboardType:
                      TextInputType.emailAddress,


                      decoration:

                      InputDecoration(

                        labelText:
                        "Email",

                        prefixIcon:

                        const Icon(
                          Icons.email_outlined,
                        ),


                        border:

                        OutlineInputBorder(

                          borderRadius:
                          BorderRadius.circular(14),

                        ),

                      ),

                    ),




                    const SizedBox(
                      height:15,
                    ),




                    TextField(

                      controller:
                      passwordController,


                      obscureText:
                      hidePassword,


                      decoration:

                      InputDecoration(

                        labelText:
                        "Password",


                        prefixIcon:

                        const Icon(
                          Icons.lock_outline,
                        ),



                        suffixIcon:

                        IconButton(

                          icon:

                          Icon(

                            hidePassword

                                ?

                            Icons.visibility_off

                                :

                            Icons.visibility,

                          ),



                          onPressed:(){

                            setState((){

                              hidePassword =
                              !hidePassword;

                            });


                          },

                        ),



                        border:

                        OutlineInputBorder(

                          borderRadius:
                          BorderRadius.circular(14),

                        ),

                      ),

                    ),




                    const SizedBox(
                      height:15,
                    ),




                    DropdownButtonFormField<String>(


                      initialValue:
                      role,



                      decoration:

                      InputDecoration(

                        labelText:
                        "Daftar sebagai",


                        border:

                        OutlineInputBorder(

                          borderRadius:
                          BorderRadius.circular(14),

                        ),

                      ),



                      items:

                      const[



                        DropdownMenuItem(

                          value:
                          "customer",

                          child:

                          Text(
                            "Customer",
                          ),

                        ),



                        DropdownMenuItem(

                          value:
                          "jastiper",

                          child:

                          Text(
                            "Jastiper",
                          ),

                        ),



                      ],



                      onChanged:(value){


                        if(value!=null){


                          setState((){

                            role=value;

                          });


                        }



                      },



                    ),




                    const SizedBox(
                      height:25,
                    ),




                    Consumer<AuthProvider>(


                      builder:(context,auth,child){


                        return SizedBox(

                          width:
                          double.infinity,


                          height:52,


                          child:

                          ElevatedButton(

                            onPressed:

                            auth.loading

                                ?

                            null

                                :

                            register,



                            style:

                            ElevatedButton.styleFrom(

                              shape:

                              RoundedRectangleBorder(

                                borderRadius:
                                BorderRadius.circular(14),

                              ),

                            ),



                            child:

                            auth.loading

                                ?

                            const SizedBox(

                              height:22,

                              width:22,

                              child:

                              CircularProgressIndicator(),

                            )



                                :

                            const Text(
                              "Register",
                            ),



                          ),


                        );



                      },


                    ),




                    const SizedBox(
                      height:10,
                    ),




                    TextButton(

                      onPressed:(){

                        Navigator.pop(context);

                      },


                      child:

                      const Text(
                        "Sudah punya akun? Login",
                      ),


                    ),



                  ],



                ),



              ),



            ],



          ),



        ),



      ),



    );



  }





  @override
  void dispose(){


    nameController.dispose();

    emailController.dispose();

    passwordController.dispose();


    super.dispose();


  }


}