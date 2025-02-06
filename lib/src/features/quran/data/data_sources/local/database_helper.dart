import 'dart:developer';

import 'package:aman_mobile/src/features/quran/data/models/ayah_model.dart';
import 'package:aman_mobile/src/features/quran/data/models/surah_model.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  factory DatabaseHelper() => _instance;

  DatabaseHelper._internal();

  Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await initDatabase();
    return _database!;
  }

  Future<Database> initDatabase() async {
    String path = join(await getDatabasesPath(), 'quran.db');
    final db = await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        // Create surahs table
        await db.execute('''
          CREATE TABLE surahs(
            id INTEGER PRIMARY KEY,
            number INTEGER,
            name TEXT,
            englishName TEXT,
            englishNameTranslation TEXT,
            revelationType TEXT
          )
        ''');

        // Create ayahs table
        await db.execute('''
          CREATE TABLE ayahs(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            number INTEGER,
            text TEXT,
            numberInSurah INTEGER,
            juz INTEGER,
            manzil INTEGER,
            page INTEGER,
            ruku INTEGER,
            hizbQuarter INTEGER,
            sajda BOOLEAN,
            surahId INTEGER,
            FOREIGN KEY (surahId) REFERENCES surahs (id)
          )
        ''');
      },
    );
    return db;
  }

  Future<void> insertSurah(SurahModel surah) async {
    final db = await database;
    await db.insert(
      'surahs',
      surah.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );

    for (var ayah in surah.ayahs) {
      await insertAyah(ayah);
      log('Surah number: ${surah.number} Ayah number ${ayah.number}');
    }
  }

  Future<void> insertAyah(AyahModel ayah) async {
    final db = await database;
    await db.insert(
      'ayahs',
      ayah.toJson(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<SurahModel>> getSurahs() async {
    final db = await database;
    final List<Map<String, dynamic>> surahJson = await db.query('surahs');

    final surahs = surahJson.map((e) {
      return SurahModel.fromJson(e);
    }).toList();

    for (var surah in surahs) {
      final List<Map<String, dynamic>> ayahJson = await db.query(
        'ayahs',
        where: 'surahId = ?',
        whereArgs: [surah.number],
      );
      final ayahList = ayahJson.map((e) => AyahModel.fromJson(e)).toList();
      surah.ayahs = ayahList;
    }

    log('Surah In Local: ${surahs.length}');

    return surahs;
  }
}
