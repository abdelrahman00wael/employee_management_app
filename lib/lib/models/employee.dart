import 'package:hive/hive.dart';

class Employee {
  final String id;
  final String name;
  final String position;
  final int age;
  final String email;

  Employee({
    required this.id,
    required this.name,
    required this.position,
    required this.age,
    required this.email,
  });

  // لتسهيل نسخ الكائن مع تغييرات محتملة
  Employee copyWith({
    String? id,
    String? name,
    String? position,
    int? age,
    String? email,
  }) {
    return Employee(
      id: id ?? this.id,
      name: name ?? this.name,
      position: position ?? this.position,
      age: age ?? this.age,
      email: email ?? this.email,
    );
  }
}

class EmployeeAdapter extends TypeAdapter<Employee> {
  @override
  final int typeId = 0;

  @override
  Employee read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{};
    for (var i = 0; i < numOfFields; i++) {
      final key = reader.readByte();
      fields[key] = reader.read();
    }
    return Employee(
      id: fields[0] as String,
      name: fields[1] as String,
      position: fields[2] as String,
      age: fields[3] as int,
      email: fields[4] as String,
    );
  }

  @override
  void write(BinaryWriter writer, Employee obj) {
    writer.writeByte(5);
    writer.writeByte(0);
    writer.write(obj.id);
    writer.writeByte(1);
    writer.write(obj.name);
    writer.writeByte(2);
    writer.write(obj.position);
    writer.writeByte(3);
    writer.write(obj.age);
    writer.writeByte(4);
    writer.write(obj.email);
  }
}
