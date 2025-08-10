import 'dart:io';
import 'dart:typed_data';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static Database? _database;
  //Nombre de la ruta de la base de datos.
  String path = "";

  String? getCurrentUserId() {
    // Obtén la instancia de FirebaseAuth
    final FirebaseAuth auth = FirebaseAuth.instance;

    // Accede al usuario actual
    final User? currentUser = auth.currentUser;

    // Si el usuario no es nulo, devuelve su UID
    return currentUser?.uid;
  }

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('main.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    path = join(dbPath, filePath);
    return await openDatabase(path, version: 1);
  }

  void deleteDatabaseFile() async {
    await deleteDatabase(path);
  }

  Future<Uint8List> getBytesFromImageFile(File miFotoFile) async {
    return await miFotoFile.readAsBytes();
  }

  Future<void> createTableForUser(Database db) async {
    final tableNutricional = 'user_${getCurrentUserId()}';
    await db.execute(
      "CREATE TABLE IF NOT EXISTS $tableNutricional(id INTEGER PRIMARY KEY, calorias TEXT, proteinas_g TEXT, carbohidratos_g TEXT, grasas_g TEXT, descripcion TEXT, time TEXT, foto BLOB)",
    );
  }

  // 6. Ejemplo de cómo usar la base de datos para insertar datos
  Future<int> insertarDatosNutricionales(
    Map<String, dynamic> macronutrientes,
  ) async {
    final db = await database; // Obtiene la instancia de la base de datos
    final tableNutricional =
        'user_${getCurrentUserId()}'; // Construye el nombre de la tabla

    // Inserta el mapa de datos en la tabla correcta
    return await db.insert(
      tableNutricional,
      macronutrientes,
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<Map<String, dynamic>>> obtenerRegistros() async {
    final db = await database;
    // Usa el método `query` para obtener todos los datos
    return await db.query('user_${getCurrentUserId()}');
  }
}
