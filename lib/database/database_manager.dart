import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

import '../models/note.dart';
import '../models/user.dart';



class DatabaseManager {


  static final DatabaseManager instance = DatabaseManager._init();


  static Database? _database;



  DatabaseManager._init();



  Future<Database> get database async {


    if (_database != null) return _database!;


    _database = await _initDB('calepin.db');


    return _database!;

  }





  // =====================================
  // Création de la base de données
  // =====================================

  Future<Database> _initDB(String filePath) async {


    final dbPath = await getDatabasesPath();


    final path = join(
      dbPath,
      filePath,
    );



    return await openDatabase(

      path,

      version: 2,


      onCreate: _createDB,


      onUpgrade: _upgradeDB,

    );

  }





  // =====================================
  // Création des tables
  // =====================================

  Future<void> _createDB(
      Database db,
      int version,
      ) async {



    await db.execute('''

      CREATE TABLE notes (

        id INTEGER PRIMARY KEY AUTOINCREMENT,

        title TEXT NOT NULL,

        content TEXT NOT NULL,

        date TEXT NOT NULL

      )

    ''');




    await db.execute('''

      CREATE TABLE users (

        id INTEGER PRIMARY KEY AUTOINCREMENT,

        name TEXT NOT NULL,

        email TEXT NOT NULL UNIQUE,

        password TEXT NOT NULL

      )

    ''');



  }





  // =====================================
  // Mise à jour de la base
  // =====================================

  Future<void> _upgradeDB(
      Database db,
      int oldVersion,
      int newVersion,
      ) async {



    if (oldVersion < 2) {


      await db.execute('''

        CREATE TABLE users (

          id INTEGER PRIMARY KEY AUTOINCREMENT,

          name TEXT NOT NULL,

          email TEXT NOT NULL UNIQUE,

          password TEXT NOT NULL

        )

      ''');


    }


  }





  // =====================================
  // NOTES
  // =====================================


  Future<Note> create(Note note) async {


    final db = await database;


    final id = await db.insert(

      'notes',

      note.toMap(),

    );


    return Note(

      id: id,

      title: note.title,

      content: note.content,

      date: note.date,

    );


  }





  Future<List<Note>> readAllNotes() async {


    final db = await database;


    final result = await db.query(

      'notes',

      orderBy: 'id DESC',

    );


    return result
        .map(
          (json) => Note.fromMap(json),
        )
        .toList();


  }





  Future<int> update(Note note) async {


    final db = await database;


    return db.update(

      'notes',

      note.toMap(),

      where: 'id = ?',

      whereArgs: [note.id],

    );


  }





  Future<int> delete(int id) async {


    final db = await database;


    return db.delete(

      'notes',

      where: 'id = ?',

      whereArgs: [id],

    );


  }





  // =====================================
  // UTILISATEURS
  // =====================================


  Future<int> createUser(UserModel user) async {


    final db = await database;


    return await db.insert(

      'users',

      user.toMap(),

    );


  }





  Future<UserModel?> loginUser(

      String email,

      String password,

      ) async {



    final db = await database;



    final result = await db.query(

      'users',


      where: 'email = ? AND password = ?',


      whereArgs: [

        email,

        password,

      ],

    );



    if (result.isNotEmpty) {


      return UserModel.fromMap(

        result.first,

      );


    }


    return null;


  }


}