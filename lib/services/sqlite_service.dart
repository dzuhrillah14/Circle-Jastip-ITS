import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';



class SQLiteService {



  Database? database;




  Future<Database> getDatabase() async {



    if(database != null){

      return database!;

    }





    final path = join(

      await getDatabasesPath(),

      'circle_jastip.db',

    );





    database = await openDatabase(


      path,

      version:1,



      onCreate:

          (db,version) async {



        await db.execute(

          '''
          CREATE TABLE messages(

          id INTEGER PRIMARY KEY AUTOINCREMENT,

          roomId TEXT,

          senderId TEXT,

          message TEXT,

          timestamp TEXT

          )

          ''',

        );



      },



    );





    return database!;



  }






  Future<void> insertMessage(

      Map<String,dynamic> data

      ) async {



    final db =
    await getDatabase();



    await db.insert(

      'messages',

      data,

    );



  }







  Future<List<Map<String,dynamic>>> getMessages()

  async {



    final db =
    await getDatabase();



    return await db.query(

      'messages',

      orderBy:
      'id DESC',

    );



  }





}