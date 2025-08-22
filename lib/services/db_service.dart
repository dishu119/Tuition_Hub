import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import '../../models/tutor.dart';
import '../../models/request.dart';

class DBService {
  static final DBService _instance = DBService._internal();
  factory DBService() => _instance;

  DBService._internal();

  Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final dbPath = await databaseFactory.getDatabasesPath();
    final path = '$dbPath/tuition_finder.db';

    return await databaseFactory.openDatabase(path, options: OpenDatabaseOptions(
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE tutors (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT,
            gender TEXT,
            location TEXT,
            subject TEXT,
            fee REAL,
            timing TEXT
          )
        ''');

        await db.execute('''
          CREATE TABLE requests (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            tutorId INTEGER,
            parentName TEXT,
            message TEXT
          )
        ''');
      },
    ));
  }

  Future<void> insertTutor(Tutor tutor) async {
    final db = await database;
    await db.insert('tutors', tutor.toMap(), conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<void> insertRequest(Request request) async {
    final db = await database;
    await db.insert('requests', request.toMap(), conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<List<Request>> getAllRequests() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query('requests');

    return List.generate(maps.length, (i) {
      return Request.fromMap(maps[i]);
    });
  }

  Future<List<Tutor>> searchTutors({
    required String subject,
    required String gender,
    required double minFee,
    required double maxFee,
  }) async {
    final db = await database;
    final List<Map<String, dynamic>> maps;

    if (gender == 'Any') {
      maps = await db.query(
        'tutors',
        where: 'subject = ? AND fee >= ? AND fee <= ?',
        whereArgs: [subject, minFee, maxFee],
      );
    } else {
      maps = await db.query(
        'tutors',
        where:
            'subject = ? AND gender = ? AND fee >= ? AND fee <= ?',
        whereArgs: [subject, gender, minFee, maxFee],
      );
    }

    return List.generate(maps.length, (i) {
      return Tutor.fromMap(maps[i]);
    });
  }
}