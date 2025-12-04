import 'package:intl/intl.dart';

class Observation {
  final int? id;
  final int hikeId; // Khóa ngoại liên kết với Bảng Hike
  final String observation;
  final DateTime time;
  final String? comments;
  final String? imagePath; // Path to saved image

  Observation({
    this.id,
    required this.hikeId,
    required this.observation,
    required this.time,
    this.comments,
    this.imagePath,
  });

  // Chuyển Map (từ SQLite) sang Object
  factory Observation.fromMap(Map<String, dynamic> map) {
    return Observation(
      id: map['id'],
      hikeId: map['hike_id'], // <-- SỬA: Phải khớp với cột 'hike_id'
      observation: map['observation'],
      time: DateTime.parse(map['time']),
      comments: map['comments'],
      imagePath: map['image_path'],
    );
  }

  // Chuyển Object sang Map (để lưu vào SQLite)
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'hike_id': hikeId, // <-- SỬA: Phải khớp với cột 'hike_id'
      'observation': observation,
      'time': time.toIso8601String(), // Lưu dạng ISO 8601
      'comments': comments,
      'image_path': imagePath,
    };
  }

  // Helper để lấy giờ:phút (ví dụ: 09:15)
  String get formattedTime {
    return DateFormat('HH:mm').format(time);
  }
}