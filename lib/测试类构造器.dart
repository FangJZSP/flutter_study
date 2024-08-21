/// 测试dart类中的继承 等关系
/// 创建类等写法

// ignore_for_file: file_names

class Person {
  String? name;
  int? age;
  String? gender;

  Person(
    String? name, {
    required this.age,
    this.gender,
  });
}

class Student extends Person {
  final String? _id;

  Student({
    String? name,
    int? age,
    String? id,
  })  : _id = id,
        super(
          name,
          age: age,
        );

  void print(String? id) {
    print(_id);
  }
}
