class teacherImpName{
  static const String id = 'id';
  static const String email  = 'email';
  static const String password  = 'password';
  static const String photoTea = "photoTea";
  static const tableName = "teacher";
  final values = [id , email, password];

}
class teaModule{
  late final int? id;
  late final String? email;
  late final String? password;

  late final String? photoTea;


  teaModule({
    required this.id,
    required this.email,
    required this.password,
    required this.photoTea,

});

  teaModule copyWith({
    int? id,
    String? email ,
    String? password,
    String? photoTea,

}) {
    return teaModule(
        id: id ?? this.id,
        email: email ?? this.email,
        password: password ?? this.password,
        photoTea: photoTea ?? this.photoTea

    );
  }
  Map<String , Object?> toJson() => {
    'id' : id,
    'email' : email,
    'password' : password,
    'photoTea' : photoTea


  };

  static teaModule fromJson(Map<String , Object?> json){
    return teaModule(
        id: json['id'] is int ? json['id'] as int? : int.tryParse(json['id'].toString()),
        email: json['email'] as String?,
        password: json['password'] as String?,
        photoTea: json['photoTea'] as String?,
    );

  }


}