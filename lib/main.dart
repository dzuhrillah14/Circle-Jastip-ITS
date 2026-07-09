import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';

import 'firebase_options.dart';


// PROVIDERS
import 'providers/auth_provider.dart';
import 'providers/broadcast_provider.dart';
import 'providers/order_provider.dart';
import 'providers/message_provider.dart';


// SCREENS
import 'screens/splash/splash_screen.dart';

import 'screens/auth/login_screen.dart';
import 'screens/auth/register_screen.dart';

import 'screens/customer/customer_home.dart';
import 'screens/jastiper/jastiper_home.dart';



Future<void> main() async {

  WidgetsFlutterBinding.ensureInitialized();


  await Firebase.initializeApp(

    options:
    DefaultFirebaseOptions.currentPlatform,

  );


  runApp(

    const CircleJastipApp(),

  );

}





class CircleJastipApp extends StatelessWidget {


  const CircleJastipApp({super.key});



  @override
  Widget build(BuildContext context) {


    return MultiProvider(

      providers: [


        ChangeNotifierProvider(

          create: (_) =>
              AuthProvider(),

        ),



        ChangeNotifierProvider(

          create: (_) =>
              BroadcastProvider(),

        ),



        ChangeNotifierProvider(

          create: (_) =>
              OrderProvider(),

        ),



        ChangeNotifierProvider(

          create: (_) =>
              MessageProvider(),

        ),



      ],



      child: MaterialApp(


        debugShowCheckedModeBanner:false,


        title:
        "Circle Jastip ITS",



        theme:

        ThemeData(

          useMaterial3:true,

          colorScheme:

          ColorScheme.fromSeed(

            seedColor:
            Colors.blue,

          ),


        ),



        initialRoute:

        "/splash",




        routes:{



          "/splash":

              (context)=>

          const SplashScreen(),





          "/login":

              (context)=>

          const LoginScreen(),




          "/register":

              (context)=>

          const RegisterScreen(),





          // CUSTOMER

          "/customer":

              (context)=>

          const CustomerHome(),




          "/customerHome":

              (context)=>

          const CustomerHome(),






          // JASTIPER


          "/jastiper":

              (context)=>

          const JastiperHome(),





          "/jastiperHome":

              (context)=>

          const JastiperHome(),




        },


      ),


    );


  }


}