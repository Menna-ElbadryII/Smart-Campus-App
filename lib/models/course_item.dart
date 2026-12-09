import 'package:hive/hive.dart';

class CourseItem extends HiveObject {
  final String id;
  final String courseName;
  final String day;
  final String time;
  final String room;

  CourseItem({
    required this.id,
    required this.courseName,
    required this.day,
    required this.time,
    required this.room,
  });

  CourseItem copyWith({
    String? id,
    String? courseName,
    String? day,
    String? time,
    String? room,
  }) {
    return CourseItem(
      id: id ?? this.id,
      courseName: courseName ?? this.courseName,
      day: day ?? this.day,
      time: time ?? this.time,
      room: room ?? this.room,
    );
  }
}

class CourseItemAdapter extends TypeAdapter<CourseItem> {
  @override
  final int typeId = 0;

  @override
  CourseItem read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return CourseItem(
      id: fields[0] as String,
      courseName: fields[1] as String,
      day: fields[2] as String,
      time: fields[3] as String,
      room: fields[4] as String,
    );
  }

  @override
  void write(BinaryWriter writer, CourseItem obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.courseName)
      ..writeByte(2)
      ..write(obj.day)
      ..writeByte(3)
      ..write(obj.time)
      ..writeByte(4)
      ..write(obj.room);
  }
}