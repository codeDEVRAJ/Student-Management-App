import 'dart:core';

class dataImpName{
  static const String id = "id";
  static const String name = 'name';
  static const String clas = 'class';
  static const String age ='age';
  static const String roll_no = 'roll_no';
  static const String gender = 'gender';
  static const String div ='div';
  static const String address = 'address';
  static const String parentsName = 'parentsName';
  static const String parentsPhone  ='parentsPhone';
  static const String imagePath = 'imagePath';
  static const String tableName = 'students';

  static final values = [id , name , clas , age , roll_no , gender, div, address , parentsName , parentsPhone , imagePath ];

}


class managerModel {
  late final int? id;
  late final String? name;
  late final String? clas;
  late final int? roll_no;
  late final String? div;
  late final int? age;
  late final String? gender;
  late final String? address;
  late final String? parentsName;
  late final String? parentsPhone;
  late final String? imagePath;


  managerModel({
    required this.id,
    required this.name,
    required this.clas,
    required this.roll_no,
    required this.div,
    required this.age,
    required this.gender,
    required this.address,
    required this.parentsName,
    required this.parentsPhone,
    required this.imagePath
  });

  managerModel copyWith({
    int? id,
    String? name,
    String? clas,
    int? roll_no,
    String? div,
    int? age,
    String? gender,
    String? address,
    String? parentsName,
    String? parentsPhone,
    String? imagePath
  }) {
    return managerModel(
      id: id ?? this.id,
      name: name ?? this.name,
      clas: clas ?? this.clas,
      roll_no: roll_no ?? this.roll_no,
      div: div ?? this.div,
      age: age ?? this.age,
      gender: gender ?? this.gender,
      address: address ?? this.address,
      parentsName: parentsName ?? this.parentsName,
      parentsPhone: parentsPhone ?? this.parentsPhone,
      imagePath:  imagePath ?? this.imagePath
    );
  }


  Map<String, Object?> toJson() =>
      {
        'id': id,
        'name': name,
        'clas': clas,
        'roll_no': roll_no,
        'div': div,
        'age': age,
        'gender': gender,
        'address': address,
        'parentsName': parentsName,
        'parentsPhone': parentsPhone,
        'imagePath' : imagePath
      };

  static managerModel fromJson(Map<String, Object?> json) =>
      managerModel(
        id: json['id'] is int ? json['id'] as int? : int.tryParse(json['id'].toString()),
        name: json['name'] as String?,
        clas: json['class'] as String?,
        roll_no: json['roll_no'] is int ? json['roll_no'] as int? : int.tryParse(json['roll_no'].toString()),
        div: json['div'] as String?,
        age: json['age'] is int ? json['age'] as int? : int.tryParse(json['age'].toString()),
        gender: json['gender'] as String?,
        address: json['address'] as String?,
        parentsName: json['parentsName'] as String?,
        parentsPhone: json['parentsPhone']?.toString(),
        imagePath: json['imagePath'] as String?,
      );

}