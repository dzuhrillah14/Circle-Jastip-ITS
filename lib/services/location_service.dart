import 'package:geolocator/geolocator.dart';

class LocationService{

  static Future<Position>getCurrentLocation()async{

    bool serviceEnabled;

    LocationPermission permission;


    serviceEnabled=
    await Geolocator.isLocationServiceEnabled();


    if(!serviceEnabled){

      throw Exception(
        "GPS belum aktif",
      );

    }



    permission=
    await Geolocator.checkPermission();



    if(permission==
        LocationPermission.denied){

      permission=
      await Geolocator.requestPermission();

    }



    if(permission==
        LocationPermission.denied){

      throw Exception(
        "Izin lokasi ditolak",
      );

    }



    if(permission==
        LocationPermission.deniedForever){

      throw Exception(
        "Izin lokasi ditolak permanen. Aktifkan dari pengaturan.",
      );

    }



    const LocationSettings settings=
    LocationSettings(

      accuracy:
      LocationAccuracy.high,

      distanceFilter:
      10,

    );



    return await Geolocator.getCurrentPosition(

      locationSettings:
      settings,

    );

  }

}