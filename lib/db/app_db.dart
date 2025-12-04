// lib/services/app_db.dart
import 'dart:io';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

// Import các model của bạn
// Hãy đảm bảo các file model này có các hàm toMap() và fromMap()
import '../models/hike.dart';
import '../models/observation.dart';

class DatabaseHelper {

  // Tên và phiên bản CSDL
  static const _dbName = 'm_hike.db';
  static const _dbVersion = 2; // Increased for image_path column

  // Tên Bảng
  static const tableHike = 'Hike';
  static const tableObservation = 'Observation';

  // Tên các cột Bảng HIKE (khớp với SQL của bạn)
  static const colHikeId = 'id';
  static const colHikeName = 'name';
  static const colHikeLocation = 'location';
  static const colHikeDate = 'date';
  static const colHikeParkingAvailable = 'parking_available';
  static const colHikeLength = 'length';
  static const colHikeDifficulty = 'difficulty';
  static const colHikeDescription = 'description';
  static const colHikeWeather = 'weather_condition';
  static const colHikeEquipment = 'equipment_needed';

  // Tên các cột Bảng OBSERVATION (khớp với SQL của bạn)
  static const colObservationId = 'id';
  static const colObservationHikeId = 'hike_id'; // Khóa ngoại
  static const colObservationText = 'observation';
  static const colObservationTime = 'time';
  static const colObservationComments = 'comments';
  static const colObservationImagePath = 'image_path'; // New column for image


  // --- THIẾT KẾ SINGLETON ---
  // Đảm bảo chỉ có một instance duy nhất của DatabaseHelper
  DatabaseHelper._privateConstructor();
  static final DatabaseHelper instance = DatabaseHelper._privateConstructor();

  // Chỉ có một kết nối CSDL duy nhất
  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  // Hàm khởi tạo CSDL (nếu chưa tồn tại)
  _initDatabase() async {
    Directory documentsDirectory = await getApplicationDocumentsDirectory();
    String path = join(documentsDirectory.path, _dbName);
    return await openDatabase(
      path,
      version: _dbVersion,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade, // Add migration support
      onConfigure: _onConfigure, // Rất quan trọng cho Khóa Ngoại
    );
  }

  // BẬT HỖ TRỢ KHÓA NGOẠI (FOREIGN KEYS)
  // Bắt buộc phải có để 'ON DELETE CASCADE' hoạt động
  Future _onConfigure(Database db) async {
    await db.execute('PRAGMA foreign_keys = ON');
  }

  // --- HÀM TẠO BẢNG ---
  // Chạy khi CSDL được tạo lần đầu tiên
  Future _onCreate(Database db, int version) async {
    // Chạy chính xác 2 câu lệnh SQL bạn đã cung cấp
    //
    await db.execute('''
      CREATE TABLE $tableHike (
        $colHikeId INTEGER PRIMARY KEY AUTOINCREMENT,
        $colHikeName TEXT NOT NULL,
        $colHikeLocation TEXT NOT NULL,
        $colHikeDate TEXT NOT NULL,
        $colHikeParkingAvailable INTEGER NOT NULL,
        $colHikeLength REAL NOT NULL,
        $colHikeDifficulty TEXT NOT NULL,
        $colHikeDescription TEXT,
        $colHikeWeather TEXT,
        $colHikeEquipment TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE $tableObservation (
        $colObservationId INTEGER PRIMARY KEY AUTOINCREMENT,
        $colObservationHikeId INTEGER NOT NULL,
        $colObservationText TEXT NOT NULL,
        $colObservationTime TEXT NOT NULL,
        $colObservationComments TEXT,
        $colObservationImagePath TEXT,
        FOREIGN KEY ($colObservationHikeId) REFERENCES $tableHike($colHikeId) ON DELETE CASCADE
      )
    ''');
  }

  // --- HÀM MIGRATION ---
  // Chạy khi cần nâng cấp database từ version cũ lên version mới
  Future _onUpgrade(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2) {
      // Add image_path column to existing Observation table
      await db.execute('''
        ALTER TABLE $tableObservation ADD COLUMN $colObservationImagePath TEXT
      ''');
    }
  }

  // --- CÁC HÀM CRUD (Create, Read, Update, Delete) ---

  // === HIKE ===

  // Thêm một Hike mới (từ đối tượng Hike)
  Future<int> insertHike(Hike hike) async {
    Database db = await instance.database;
    // .toMap() là hàm bạn phải tự định nghĩa trong model 'hike.dart'
    // Nó chuyển object Hike thành Map<String, dynamic>
    return await db.insert(tableHike, hike.toMap());
  }

  // Lấy tất cả các Hikes (trả về List<Hike>)
  Future<List<Hike>> getAllHikes() async {
    Database db = await instance.database;
    final List<Map<String, dynamic>> maps = await db.query(tableHike, orderBy: '$colHikeName ASC');

    // .fromMap() là hàm bạn phải tự định nghĩa trong model 'hike.dart'
    // Nó chuyển Map<String, dynamic> thành object Hike
    return List.generate(maps.length, (i) {
      return Hike.fromMap(maps[i]);
    });
  }

  // Cập nhật một Hike (từ đối tượng Hike)
  Future<int> updateHike(Hike hike) async {
    Database db = await instance.database;
    return await db.update(
      tableHike,
      hike.toMap(),
      where: '$colHikeId = ?',
      whereArgs: [hike.id],
    );
  }

  // Xóa một Hike (bằng ID)
  // NHỜ CÓ 'ON DELETE CASCADE', TẤT CẢ OBSERVATION CỦA HIKE NÀY CŨNG SẼ BỊ XÓA
  Future<int> deleteHike(int id) async {
    Database db = await instance.database;
    return await db.delete(
      tableHike,
      where: '$colHikeId = ?',
      whereArgs: [id],
    );
  }

  // Xóa TOÀN BỘ Hikes (và Observations) - (Cho nút Reset)
  Future<void> deleteAllHikes() async {
    Database db = await instance.database;
    await db.delete(tableHike);
  }

  // === OBSERVATION ===

  // Thêm một Observation mới (từ đối tượng Observation)
  Future<int> insertObservation(Observation observation) async {
    Database db = await instance.database;
    // .toMap() từ model 'observation.dart'
    return await db.insert(tableObservation, observation.toMap());
  }

  // Lấy TẤT CẢ observations của MỘT Hike (bằng Hike ID)
  Future<List<Observation>> getObservationsForHike(int hikeId) async {
    Database db = await instance.database;
    final List<Map<String, dynamic>> maps = await db.query(
      tableObservation,
      where: '$colObservationHikeId = ?',
      whereArgs: [hikeId],
      orderBy: '$colObservationTime ASC', // Sắp xếp theo thời gian
    );

    // .fromMap() từ model 'observation.dart'
    return List.generate(maps.length, (i) {
      return Observation.fromMap(maps[i]);
    });
  }

  // Cập nhật một Observation
  Future<int> updateObservation(Observation observation) async {
    Database db = await instance.database;
    return await db.update(
      tableObservation,
      observation.toMap(),
      where: '$colObservationId = ?',
      whereArgs: [observation.id],
    );
  }

  // Xóa một Observation (bằng ID)
  Future<int> deleteObservation(int id) async {
    Database db = await instance.database;
    return await db.delete(
      tableObservation,
      where: '$colObservationId = ?',
      whereArgs: [id],
    );
  }

// (Bạn có thể thêm hàm xóa tất cả Observations của một Hike nếu cần)
}