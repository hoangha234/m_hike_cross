enum DifficultyLevel { easy, medium, hard, veryHard }

extension DifficultyLevelExtension on DifficultyLevel {
  String get displayName {
    switch (this) {
      case DifficultyLevel.easy:
        return 'Easy';
      case DifficultyLevel.medium:
        return 'Normal';
      case DifficultyLevel.hard:
        return 'Hard';
      case DifficultyLevel.veryHard:
        return 'Very Hard';
    }
  }

  static DifficultyLevel fromDisplayName(String name) {
    switch (name) {
      case 'Easy':
        return DifficultyLevel.easy;
      case 'Normal':
        return DifficultyLevel.medium;
      case 'Hard':
        return DifficultyLevel.hard;
      case 'Very Hard':
        return DifficultyLevel.veryHard;
      default:
        return DifficultyLevel.easy;
    }
  }
}

class Hike {
  final int? id;
  final String name;
  final String location;
  final DateTime date;
  final bool parkingAvailable;
  final double length;
  final DifficultyLevel difficulty;
  final String? description;

  // <-- THÊM MỚI: 2 trường từ CSDL
  final String? weatherCondition;
  final String? equipmentNeeded;

  Hike({
    this.id,
    required this.name,
    required this.location,
    required this.date,
    required this.parkingAvailable,
    required this.length,
    required this.difficulty,
    this.description,
    // <-- THÊM MỚI: Vào constructor
    this.weatherCondition,
    this.equipmentNeeded,
  });

  // <-- SỬA ĐỔI: Cập nhật hàm fromMap để khớp với CSDL
  factory Hike.fromMap(Map<String, dynamic> map) {
    return Hike(
      id: map['id'],
      name: map['name'],
      location: map['location'],
      date: DateTime.parse(map['date']),
      // Đọc 'parking_available' (INTEGER) từ CSDL
      parkingAvailable: map['parking_available'] == 1,
      // Đọc 'length' (REAL) từ CSDL, ép kiểu an toàn
      length: (map['length'] as num).toDouble(),
      difficulty: DifficultyLevelExtension.fromDisplayName(map['difficulty']),
      description: map['description'],
      // <-- THÊM MỚI: Đọc 2 trường mới
      weatherCondition: map['weather_condition'],
      equipmentNeeded: map['equipment_needed'],
    );
  }

  // <-- SỬA ĐỔI: Cập nhật hàm toMap để khớp với CSDL
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'location': location,
      // Lưu trữ ngày dưới dạng 'yyyy-MM-dd' (TEXT)
      'date': date.toIso8601String().split('T')[0],
      // Lưu trữ bool dưới dạng INTEGER (0 hoặc 1)
      'parking_available': parkingAvailable ? 1 : 0,
      'length': length,
      'difficulty': difficulty.displayName,
      'description': description,
      // <-- THÊM MỚI: Ghi 2 trường mới
      'weather_condition': weatherCondition,
      'equipment_needed': equipmentNeeded,
    };
  }
}