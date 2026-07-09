class UserModel{

  final String id;
  final String name;
  final String email;
  final String role;
  final bool isOnline;
  final String imageUrl;


  UserModel({

    required this.id,

    required this.name,

    required this.email,

    required this.role,

    required this.isOnline,

    required this.imageUrl,

  });



  factory UserModel.fromMap(

      String id,

      Map<String,dynamic> data,

      ){

    return UserModel(

      id:id,

      name:
      data["name"] ?? "User",

      email:
      data["email"] ?? "",

      role:
      data["role"] ?? "customer",

      isOnline:
      data["isOnline"] ?? false,

      imageUrl:
      data["imageUrl"] ?? "",

    );

  }



  Map<String,dynamic> toMap(){

    return {

      "name":name,

      "email":email,

      "role":role,

      "isOnline":isOnline,

      "imageUrl":imageUrl,

    };

  }



  UserModel copyWith({

    String? name,

    String? email,

    String? role,

    bool? isOnline,

    String? imageUrl,

  }){

    return UserModel(

      id:id,

      name:
      name ?? this.name,

      email:
      email ?? this.email,

      role:
      role ?? this.role,

      isOnline:
      isOnline ?? this.isOnline,

      imageUrl:
      imageUrl ?? this.imageUrl,

    );

  }



}