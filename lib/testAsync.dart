void main() {
  test1();
  test2();
  loadData();
}

Future<void> loadData() async {
  await Future.delayed(const Duration(milliseconds: 500));
  print('nihao');
}

Future func1() async {
  print('func1 start');
  await Future.delayed(const Duration(milliseconds: 700));
  print('func1 end');
}

Future func2() async {
  await Future.delayed(const Duration(milliseconds: 600));
  print('func2 end');
}

void test1() {
  print('start1');
  func1();
  print('end1');
}

void test2() {
  print('start2');
  print('func2 start');
  func2();
  print('end2');
}
