import 'package:flutter/material.dart';

import '../../services/auth_service.dart';



class LoginScreen extends StatefulWidget {


  const LoginScreen({

    super.key,

  });




  @override
  State<LoginScreen> createState() =>
      _LoginScreenState();



}






class _LoginScreenState
    extends State<LoginScreen> {



  final emailController =
  TextEditingController();



  final passwordController =
  TextEditingController();




  final AuthService authService =
  AuthService();




  bool loading = false;


  bool hidePassword = true;








  Future<void> login() async {



    FocusScope.of(context).unfocus();




    final email =

    emailController.text.trim();




    final password =

    passwordController.text.trim();







    if(email.isEmpty || password.isEmpty){



      ScaffoldMessenger.of(context)

          .showSnackBar(



        const SnackBar(



          content:

          Text(

            "Email dan password wajib diisi",

          ),



        ),



      );



      return;



    }







    setState((){



      loading = true;



    });







    try{





      final credential =

      await authService.login(

        email,

        password,

      );








      final user =

          credential.user;







      if(user == null){



        throw Exception(

          "User tidak ditemukan",

        );



      }








      final role =

      await authService.getUserRole(

        user.uid,

      );







      if(!mounted){

        return;

      }







      if(role == "jastiper"){



        Navigator.pushReplacementNamed(

          context,

          "/jastiperHome",

        );



      }

      else if(role == "customer"){



        Navigator.pushReplacementNamed(

          context,

          "/customerHome",

        );



      }

      else{



        throw Exception(

          "Role pengguna tidak ditemukan",

        );



      }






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

            e.toString()

                .replaceFirst(

              "Exception: ",

              "",

            ),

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



      backgroundColor:

      const Color(0xfff5f7fb),






      body:

      SafeArea(



        child:

        Center(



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



                  "Circle Jastip ITS",



                  style:

                  TextStyle(



                    fontSize:32,



                    fontWeight:

                    FontWeight.bold,



                  ),



                ),






                const SizedBox(

                  height:8,

                ),






                const Text(



                  "Login untuk melanjutkan",



                  style:

                  TextStyle(



                    color:

                    Colors.grey,



                    fontSize:16,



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



                        blurRadius:

                        20,



                        offset:

                        const Offset(

                          0,

                          10,

                        ),



                      ),



                    ],



                  ),







                  child:

                  Column(



                    children:[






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

                        height:16,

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

                        height:25,

                      ),







                      SizedBox(



                        width:

                        double.infinity,



                        height:

                        52,








                        child:

                        ElevatedButton(



                          style:

                          ElevatedButton.styleFrom(



                            shape:

                            RoundedRectangleBorder(



                              borderRadius:

                              BorderRadius.circular(14),



                            ),



                          ),





                          onPressed:

                          loading

                              ?

                          null

                              :

                          login,







                          child:

                          loading



                              ?



                          const SizedBox(



                            width:24,



                            height:24,



                            child:

                            CircularProgressIndicator(



                              strokeWidth:3,



                            ),



                          )



                              :



                          const Text(



                            "Login",



                            style:

                            TextStyle(



                              fontSize:17,



                              fontWeight:

                              FontWeight.bold,



                            ),



                          ),





                        ),



                      ),








                      const SizedBox(

                        height:10,

                      ),








                      TextButton(



                        onPressed:(){



                          Navigator.pushNamed(

                            context,

                            "/register",

                          );



                        },



                        child:

                        const Text(



                          "Belum punya akun? Register",



                        ),



                      ),






                    ],



                  ),



                ),






              ],



            ),



          ),



        ),



      ),



    );



  }








  @override
  void dispose(){



    emailController.dispose();



    passwordController.dispose();




    super.dispose();



  }



}