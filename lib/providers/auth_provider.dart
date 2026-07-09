import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/user_model.dart';
import '../services/auth_service.dart';


class AuthProvider extends ChangeNotifier{


  final AuthService service =
  AuthService();



  User? _user;

  User? get user => _user;



  UserModel? _userModel;

  UserModel? get userModel => _userModel;



  bool _loading=false;

  bool get loading=>_loading;




  Future<void> login(
      String email,
      String password,
      ) async{


    _loading=true;
    notifyListeners();


    try{


      final credential =
      await service.login(
        email,
        password,
      );



      _user =
          credential.user;



      if(_user!=null){


        _userModel =
        await service.getUser(
          _user!.uid,
        );



        await service.setOnline(
          _user!.uid,
          true,
        );


      }


    }catch(e){


      _loading=false;
      notifyListeners();

      rethrow;


    }


    _loading=false;
    notifyListeners();


  }





  Future<void> register({


    required String email,

    required String password,

    required String name,

    required String role,


  })async{


    _loading=true;
    notifyListeners();



    try{


      final credential =
      await service.register(

        email:email,

        password:password,

        name:name,

        role:role,

      );



      _user =
          credential.user;



      if(_user!=null){


        _userModel =
        await service.getUser(
          _user!.uid,
        );



        await service.setOnline(
          _user!.uid,
          true,
        );


      }



    }catch(e){


      _loading=false;
      notifyListeners();

      rethrow;


    }



    _loading=false;
    notifyListeners();


  }




  Future<String?> getUserRole()async{


    if(_user==null){

      return null;

    }


    return await service.getUserRole(
      _user!.uid,
    );


  }





  Future<void> refreshUser()async{


    if(_user==null)return;


    _userModel =
    await service.getUser(
      _user!.uid,
    );


    notifyListeners();


  }




  Future<void> logout()async{


    if(_user!=null){


      await service.setOnline(
        _user!.uid,
        false,
      );


    }



    await service.logout();



    _user=null;

    _userModel=null;



    notifyListeners();


  }



}