class Person {
  String name;
  int age;

  Person(this.name, this.age);

  factory Person.personNew() {
    return Person('cy', 1);
  }

  void sayHello() {
    print('Hello, my name is $name.');
  }

  void celebrateBirthday() {
    age++;
    print('Happy birthday to me! Now I am $age years old.');
  }
}

void main() {
  final person = Person.personNew()
    ..name = 'Alice'
    ..age = 25;

  // 错误
  // person
  //   ..sayHello = () {
  //     print('fix hello');
  //   };

  person
    ..sayHello()
    ..celebrateBirthday();
}
